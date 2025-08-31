//
//  Transaction.swift
//  GDengi
//
//  Created by Ігор Захарко on 20.05.2025.
//

import Foundation
import SwiftData

@Model
class Transaction: Identifiable {
    var id: UUID
    var date: Date
    var type: TransactionType
    var wallet: TransactionWallet
    var details: String
    var hasItems: Bool
    var items: [TransactionItem]
    
    var totalPrice: Decimal {
        var price: Decimal = 0
        for index in items {
            price += index.price
        }
        return price
    }
    
    
    init(id: UUID = UUID(), type: TransactionType, date: Date, wallet: TransactionWallet, details: String, items: [TransactionItem] = [], hasItems: Bool) {
        self.id = id
        self.date = date
        self.type = type
        self.wallet = wallet
        self.details = details
        self.items = items
        self.hasItems = hasItems
    }
}

enum TransactionType: String, Codable, Hashable {
    case expense = "Витрата"
    case income = "Дохід"
    case transfer = "Трансфер"
    
    mutating func next() {
        switch self {
        case .expense:
            self = .income
        case .income:
            self = .transfer
        case .transfer:
            self = .expense
        }
    }
}
