//
//  TransactionViewModel.swift
//  GDengi
//
//  Created by Ігор Захарко on 11.08.2025.
//

import Foundation
import SwiftData

@MainActor
class TransactionViewModel: ObservableObject {
    @Published var details: String = ""
    @Published var date: Date = Date()
    @Published var type: TransactionType = .expense
    @Published var wallet: TransactionWallet
    @Published var transferWallet: TransactionWallet?
    @Published var hasItems: Bool
    @Published var items: [TransactionItem] = [TransactionItem(category: "", name: "", price: 0, unit: Unit(type: .piece, count: 1))]
    

    var isEdit: Bool
    private var existingTransaction: Transaction?

    // Новий порожній — вимагає гаманець
    init(wallet: Wallet) {
        self.wallet = TransactionWallet(from: wallet)
        self.isEdit = false
        self.hasItems = false
    }

    // Редагування — беремо зліпки з існуючої транзакції
    init(transaction: Transaction) {
        self.details = transaction.details
        self.date = transaction.date
        self.type = transaction.type
        self.wallet = transaction.wallet
        self.items = transaction.items
        self.isEdit = true
        self.hasItems = transaction.hasItems
        self.existingTransaction = transaction
        
    }

    // Створення нової з оригіналів
//    init(wallet: Wallet, originalItems: [Item], unitAmounts: [UUID: Double]) {
//        self.wallet = TransactionWallet(from: wallet)
//        self.items = originalItems.map { item in
//            let amount = unitAmounts[item.id] ?? 1
//            return TransactionItem(from: item, unitAmount: amount)
//        }
//        self.isEdit = false
//    }
    
    func setItem(_ item: Item) {
        if !hasItems {
            items.removeAll()
            hasItems = true
        }
        if let i = items.firstIndex(where: {$0.id == item.id}) {
            items[i].unit.count += 1
        } else {
            items.append(TransactionItem(from: item, unitAmount: 1))
        }
    }

    func save(using context: ModelContext) {
        if let transactionToUpdate = existingTransaction {
            // 1️⃣ Обчислюємо різницю для редагування
            let oldTotal = transactionToUpdate.totalPrice
            let newTotal = items.reduce(0) { $0 + $1.price }
            
            let oldWalletID = transactionToUpdate.wallet.id
            
            // Якщо тип транзакції або гаманець змінилися, коригуємо старий гаманець
            if let oldWallet = try? context.fetch(
                FetchDescriptor<Wallet>(predicate: #Predicate { $0.id == oldWalletID })
            ).first {
                switch transactionToUpdate.type {
                case .expense:
                    oldWallet.amount += oldTotal // повертаємо витрачене
                case .income:
                    oldWallet.amount -= oldTotal // віднімаємо раніше додане
                case .transfer:
                    // повертаємо в старий вихідний гаманець
                    oldWallet.amount += oldTotal
                    // знімаємо з колишнього отримувача, якщо існує
                    if let oldTransferID = transferWallet?.id,
                       let oldDestination = try? context.fetch(
                           FetchDescriptor<Wallet>(predicate: #Predicate { $0.id == oldTransferID })
                       ).first {
                        oldDestination.amount -= oldTotal
                    }
                }
            }
            
            // 2️⃣ Оновлюємо дані транзакції
            transactionToUpdate.details = details
            transactionToUpdate.date = date
            transactionToUpdate.type = type
            transactionToUpdate.wallet = wallet
            transactionToUpdate.items = items
            transactionToUpdate.hasItems = hasItems
            
            // 3️⃣ Коригуємо новий гаманець, якщо він існує
            if let newWallet = try? context.fetch(
                FetchDescriptor<Wallet>(predicate: #Predicate { $0.id == wallet.id })
            ).first {
                switch type {
                case .expense:
                    newWallet.amount -= newTotal
                case .income:
                    newWallet.amount += newTotal
                case .transfer:
                    newWallet.amount -= newTotal
                    if let transferID = transferWallet?.id,
                       let newDestination = try? context.fetch(
                           FetchDescriptor<Wallet>(predicate: #Predicate { $0.id == transferID })
                       ).first {
                        newDestination.amount += newTotal
                    }
                }
            }
            
        } else {
            // --- Створення нової транзакції ---
            let newTransaction = Transaction(
                type: type,
                date: date,
                wallet: wallet,
                details: details,
                items: items,
                hasItems: hasItems
            )

            let total = newTransaction.totalPrice

            if let realWallet = try? context.fetch(
                FetchDescriptor<Wallet>(predicate: #Predicate { $0.id == wallet.id })
            ).first {
                switch type {
                case .expense:
                    realWallet.amount -= total
                case .income:
                    realWallet.amount += total
                case .transfer:
                    realWallet.amount -= total
                    if let transferID = transferWallet?.id,
                       let destination = try? context.fetch(
                           FetchDescriptor<Wallet>(predicate: #Predicate { $0.id == transferID })
                       ).first {
                        destination.amount += total
                    }
                }
            }

            context.insert(newTransaction)
            self.existingTransaction = newTransaction
            self.isEdit = true
        }
        
        do {
            try context.save()
        } catch {
            print("❌ Помилка при збереженні транзакції: \(error.localizedDescription)")
        }
    }
    
    func delete(using context: ModelContext) {
        guard let transactionToDelete = existingTransaction else { return }
        
        let total = transactionToDelete.totalPrice

        if let realWallet = try? context.fetch(
            FetchDescriptor<Wallet>(predicate: #Predicate { $0.id == wallet.id })
        ).first {
            switch type {
            case .expense:
                realWallet.amount += total
            case .income:
                realWallet.amount -= total
            case .transfer:
                realWallet.amount += total
                if let transferID = transferWallet?.id,
                   let destination = try? context.fetch(
                       FetchDescriptor<Wallet>(predicate: #Predicate { $0.id == transferID })
                   ).first {
                    destination.amount -= total
                }
            }
        }
        
        context.delete(transactionToDelete)
        
        
        
        do {
            try context.save()
        } catch {
            print("❌ Помилка при видаленні транзакції: \(error.localizedDescription)")
        }
    }
}
