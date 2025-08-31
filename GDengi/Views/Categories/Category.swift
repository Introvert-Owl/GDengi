//
//  Category.swift
//  GDengi
//
//  Created by Ігор Захарко on 11.07.2025.
//

import Foundation
import SwiftData

@Model
class Category {
    @Attribute(.unique) var id: UUID
    var name: String
    var sortOrder: Int

    var parentCategory: Category?
    var hasItems: Bool

    @Relationship(deleteRule: .cascade, inverse: \Category.parentCategory)
    var childCategories: [Category]
    @Relationship(deleteRule: .nullify, inverse: \Item.category)
    var items: [Item] = []
    
    init(id: UUID = UUID(), name: String, sortOrder: Int, parentCategory: Category? = nil, hasItems: Bool = false) {
        self.id = id
        self.name = name
        self.sortOrder = sortOrder
        self.parentCategory = parentCategory
        self.childCategories = []
        self.hasItems = hasItems
    }
}

