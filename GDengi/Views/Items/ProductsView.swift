//
//  ProductsView.swift
//  GDengi
//
//  Created by Ігор Захарко on 05.08.2025.
//

import SwiftUI
import SwiftData

struct ProductsView: View {
    var transactionViewModel: TransactionViewModel?
    var category: Category?

    @Query(sort: \Item.name)
    private var allItems: [Item]

    init(category: Category?) {
        self.category = category

        if let category {
            let categoryID = category.id
            _allItems = Query(filter: #Predicate<Item> { item in
                item.category?.id == categoryID
            }, sort: \.name)
        } else {
            _allItems = Query(filter: #Predicate<Item> { item in
                item.category == nil
            }, sort: \.name)
        }
    }
    
    init(category: Category?, model: TransactionViewModel?) {
        self.init(category: category)
        self.transactionViewModel = model
    }

    var body: some View {
        List {
            ForEach(allItems) { item in
                HStack {
                    Text(item.name)
                        .padding()
                    Spacer()
                    Text("\(item.price)")
                        .padding()
                }
                .background(Color.gray.opacity(0.1))
                .cornerRadius(8)
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
                .onTapGesture {
                    if let model = transactionViewModel {
                        Coordinator.shared.go(
                            .transactionEdit(model: model)
                        )
                        model.setItem(item)
                    } else {
                        Coordinator.shared.go(
                            .itemEdit(item: item),
                            isNeedHistory: true
                        )
                    }
                }
            }
            
            if true {
                HStack {
                    Spacer()
                    Text("➕").foregroundColor(.blue).padding()
                    Spacer()
                }
                .background(Color.gray.opacity(0.1))
                .cornerRadius(8)
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
                .onTapGesture {
                    Coordinator.shared.go(
                        .itemCreate(category: category),
                        isNeedHistory: true
                    )
                }
            }
            
        }
    }
}
