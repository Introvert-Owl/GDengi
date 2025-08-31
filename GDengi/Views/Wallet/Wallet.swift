//
//  Wallet.swift
//  GDengi
//
//  Created by Ігор Захарко on 04.08.2025.
//

import Foundation
import SwiftData

@Model
class Wallet: Identifiable {
    @Attribute(.unique) var id: UUID
    var name: String
    var amount: Decimal

    
    init(id: UUID = UUID(), name: String, amount: Decimal = 0) {
        self.id = id
        self.name = name
        self.amount = amount
    }
}

extension Wallet {
    func toTransactionWallet() -> TransactionWallet {
        TransactionWallet(from: self)
    }
}

struct TransactionWallet: Codable, Hashable {
    var id: UUID
    var name: String
    
    init(id: UUID = UUID(), name: String) {
        self.id = id
        self.name = name
    }
    
    init(from wallet: Wallet) {
        self.id = wallet.id
        self.name = wallet.name
    }
}

