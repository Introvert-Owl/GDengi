//
//  CategoryViewModel.swift
//  GDengi
//
//  Created by Ігор Захарко on 06.08.2025.
//

import Foundation
import SwiftData

@MainActor
class CategoryViewModel: ObservableObject {
    @Published var category: Category
    @Published var selectedCategory: Category?
    @Published var categoryList: [Category] = []
    
    let isEdit: Bool
    private var categoryForEdit: Category?
    private var tempContext: ModelContext
    private var mainContext: ModelContext
    
    // MARK: - Init for Create
    init(parent: Category?, modelContainer: ModelContainer, mainContext: ModelContext) {
        self.tempContext = ModelContext(modelContainer)
        self.mainContext = mainContext
        
        let newCategory = Category(name: "", sortOrder: 0)
        if let parent = parent {
            newCategory.parentCategory = parent
        }
        
        self.category = newCategory
        self.selectedCategory = parent
        self.isEdit = false
    }
    
    // MARK: - Init for Edit
    init(parent: Category?, categoryForEdit: Category, mainContext: ModelContext) {
        self.category = categoryForEdit
        self.selectedCategory = parent
        self.categoryForEdit = categoryForEdit
        self.isEdit = true
        
        self.mainContext = mainContext
        self.tempContext = mainContext // редагування без тимчасового
    }
    
    // MARK: - Save Category
    func saveCategory() {
        category.parentCategory = selectedCategory
        
        if !isEdit {
            mainContext.insert(category)
        }
        
        do {
            try mainContext.save()
        } catch {
            print("❌ Помилка при збереженні категорії: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Delete Category
    func deleteCategory() {
        mainContext.delete(category)
        do {
            try mainContext.save()
        } catch {
            print("❌ Помилка при видаленні категорії: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Завантаження категорій для Picker
    func fetchCategories() {
        do {
            let descriptor = FetchDescriptor<Category>(
                sortBy: [SortDescriptor(\.sortOrder, order: .forward)]
            )
            let categories = try mainContext.fetch(descriptor)
            self.categoryList = categories.filter {
                $0.id != category.id
            }
        } catch {
            print("❌ Помилка при завантаженні категорій: \(error.localizedDescription)")
        }
    }
}
