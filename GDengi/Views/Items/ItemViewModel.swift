//
//  ItemViewModel.swift
//  GDengi
//
//  Created by Ігор Захарко on 09.08.2025.
//

import Foundation


import SwiftData
import SwiftUI

@MainActor
class ItemViewModel: ObservableObject {
    @Published var item: Item? // nil для нового товару, не в контексті
    @Published var category: Category?
    @Published var name: String = ""
    @Published var priceString: String = ""
    @Published var unit: UnitType = .piece
    
    let isEdit: Bool
    
    // Створення нового товару
    init(category: Category?) {
        self.isEdit = false
        self.category = category
        self.name = ""
        self.priceString = ""
        self.unit = .piece
    }
    
    // Редагування існуючого товару
    init(item: Item) {
        self.isEdit = true
        self.item = item
        self.category = item.category
        self.name = item.name
        self.priceString = "\(item.price)"
        self.unit = item.unit
    }
    
    // Копіювання ViewModel
    init(viewModel: ItemViewModel) {
        self.isEdit = viewModel.isEdit
        self.item = viewModel.item
        self.category = viewModel.category
        self.name = viewModel.name
        self.priceString = viewModel.priceString
        self.unit = viewModel.unit
    }
    
    func setCategory(_ category: Category?) {
        self.category = category
    }
    
    // MARK: - Збереження товару
    func save(using context: ModelContext) {
        let price = Decimal(string: priceString.filteredDecimal()) ?? 0
        
        if isEdit, let existingItem = item {
            // Редагування
            existingItem.category = category
            existingItem.name = name
            existingItem.price = price
            existingItem.unit = unit
        } else {
            // Створення нового Item тільки зараз
            let newItem = Item(category: category, name: name, price: price, unitType: unit)
            context.insert(newItem)
            self.item = newItem
        }
        
        if let category = category {
            category.hasItems = true
        }
        
        try? context.save()
    }
    
    // MARK: - Видалення товару
    func delete(using context: ModelContext) {
        guard isEdit, let existingItem = item else { return }
        context.delete(existingItem)
        try? context.save()
    }
}
