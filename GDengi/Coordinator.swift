//
//  Coordinator.swift
//  GDengi
//
//  Created by Ігор Захарко on 08.07.2025.
//

import SwiftUI

final class Coordinator: ObservableObject {
    static let shared = Coordinator()
    
    @Published var selectedTab: Tab = .main

    struct Screen: Identifiable, Equatable {
        var id = UUID()
        
        static func == (lhs: Screen, rhs: Screen) -> Bool{
            lhs.id == rhs.id
        }
    
        let view: () -> AnyView

        static let settings = Screen { AnyView(Settings()) }
        static let main = Screen { AnyView(MainMenu()) }
        static let superCategory = Screen { AnyView(CategoryView()) }
        static let summary = Screen { AnyView(SummaryView()) }
        static let shoppingList = Screen { AnyView(ShoppingList())}
        static var walletCreate = Screen { AnyView(WalletEditView())}
        static var transactionCreate = Screen { AnyView(TransactionEditView())}
        
        
        static func transactionInfo(of transaction: Transaction) -> Screen {
            Screen { AnyView(TransactionInfo(transaction: transaction)) }
        }

        static func subCategory(_ category: Category) -> Screen {
            Screen { AnyView(CategoryView(parentCategory: category)) }
        }
        
        static func productsList(of category: Category?) -> Screen {
            Screen { AnyView(ProductsView(category: category)) }
        }
        
        static func categoryCreate(_ parent: Category?) -> Screen {
            Screen { AnyView(CategoryEditView(parent: parent)) }
        }
        static func categoryEdit(_ parent: Category?, category: Category) -> Screen {
            Screen { AnyView(CategoryEditView(parent: parent, categoryForEdit: category)) }
        }
        static func categoryEmpty(_ category: Category) -> Screen {
            Screen { AnyView(EmptyCategoryView(category: category))}
        }
        static func walletEdit(wallet: Wallet) -> Screen {
            Screen { AnyView(WalletEditView(wallet: wallet)) }
        }
        static func itemCreate(category: Category?) -> Screen {
            Screen { AnyView(ItemEditView(category: category)) }
        }
        static func itemEdit(item: Item) -> Screen {
            Screen { AnyView(ItemEditView(item: item)) }
        }
        static func itemEdit(model: ItemViewModel) -> Screen {
            Screen { AnyView(ItemEditView(model: model)) }
        }
        static func itemBuy(category: Category?, model: TransactionViewModel?) -> Screen {
            Screen { AnyView(ProductsView(category: category, model: model)) }
        }
        static func categorySelect(_ category: Category?, model: ItemViewModel?) -> Screen {
            Screen { AnyView(CategoryView(parentCategory: category, model: model)) }
        }
        static func categorySelect(_ category: Category?, model: TransactionViewModel?) -> Screen {
            Screen { AnyView(CategoryView(parentCategory: category, model: model)) }
        }
        static func transactionEdit(transaction: Transaction) -> Screen {
            Screen { AnyView(TransactionEditView(transaction: transaction)) }
        }
        static func transactionEdit(model: TransactionViewModel) -> Screen {
            Screen { AnyView(TransactionEditView(model: model)) }
        }
    
    }
    

    @Published var current = Screen.main

    var view: some View {
        current.view().environmentObject(self)
    }

    private var checkPoint: Screen = .main
    private var history: [Screen] = []
    
    var isHistoryEmpty: Bool {
        var result: Bool
        if history.isEmpty {
            result = true
        } else { result = false }
        return result
    }
    
    func createCheckPoint() {
        checkPoint = current
    }
    
    // Перехід на новий екран
    func go(_ screen: Screen, isNeedHistory: Bool = false, isNeedResetHistory: Bool = false) {
        if isNeedResetHistory {
            history.removeAll()
        }
        if isNeedHistory {
            history.append(current)
        }
        current = screen
    }
    
    // Крок назад
    func back() {
        if let last = history.popLast() {
            current = last
        } else {
            // Якщо історія пуста — повертаємось на корінь вкладки
            switch selectedTab {
            case .main:
                current = .main
            case .products:
                current = .superCategory
            case .list:
                current = .shoppingList
            }
        }
    }
    
    func backToCheckPoint() {
        if !isHistoryEmpty {
            if current != checkPoint {
                go(history.popLast() ?? .main)
                backToCheckPoint()
            }
        }
    }
    
    // Скидання історії конкретної вкладки
    func resetHistory() {
        history.removeAll()
    }
}

