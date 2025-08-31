//
//  Item.swift
//  GDengi
//
//  Created by Ігор Захарко on 08.08.2025.
//

import Foundation
import SwiftData



@Model
class Item {
    @Attribute(.unique) var id: UUID = UUID()
    var category: Category?
    var name: String
    var price: Decimal
    var unit: UnitType

    init(category: Category?, name: String, price: Decimal, unitType: UnitType) {
        self.category = category
        self.name = name
        self.price = price
        self.unit = unitType
    }
}

extension Item {
    func toTransactionItem(unitAmount: Double) -> TransactionItem {
        TransactionItem(from: self, unitAmount: unitAmount)
    }
}

struct TransactionItem: Codable, Identifiable {
    var id: UUID
    var category: String
    var name: String
    var price: Decimal
    var unit: Unit
    
    
    init(id: UUID = UUID(), category: String, name: String, price: Decimal, unit: Unit) {
        self.id = id
        self.category = category
        self.name = name
        self.price = price
        self.unit = unit
    }
    
    init(from item: Item, unitAmount: Double) {
        self.id = item.id
        self.category = item.category?.name ?? "Без категорії"
        self.name = item.name
        self.price = item.price
        self.unit = Unit(type: item.unit, count: unitAmount)
    }
}

// : Одиниця виміру
struct Unit: Codable {
    var type: UnitType
    var count: Double
}


enum UnitType: String, Codable, CaseIterable {
    case piece = "шт"
    case kilogram = "кг"
    case liter = "л"
    case meter = "м"
    case gram = "г"
    case milliliter = "мл"
    case centimeter = "см"
    case squareMeter = "кв.м"
    case cubicMeter = "куб.м"
    case hour = "год"
    case day = "доба"
    case month = "міс"
    case service = "посл"
}

