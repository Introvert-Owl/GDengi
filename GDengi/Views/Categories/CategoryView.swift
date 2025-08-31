//
//  CategoryView.swift
//  GDengi
//
//  Created by Ігор Захарко on 11.07.2025.
//

import SwiftUI
import SwiftData

struct CategoryView: View {
    
    var itemViewModel: ItemViewModel? = nil
    var transactionViewModel: TransactionViewModel? = nil
    let parent: Category?
    
    @State private var isEdit = false
    
    @Environment(\.modelContext) private var context
    @Query private var allCategories: [Category]
    
    @State private var currentCategoriesLocal: [Category] = []
    
    private var currentCategories: [Category] {
        currentCategoriesLocal
    }
    
    private func filteredAndSortedCategories() -> [Category] {
        allCategories
            .filter { $0.parentCategory?.id == parent?.id || (parent == nil && $0.parentCategory == nil) }
            .sorted { $0.sortOrder < $1.sortOrder }
    }
    
    var body: some View {
        VStack {
            HStack {
                if !Coordinator.shared.isHistoryEmpty {
                    Text("Назад")
                        .padding(.horizontal)
                        .onTapGesture { Coordinator.shared.back() }
                }
                
                Spacer()
                
                if itemViewModel == nil {
                    Text(isEdit ? "Припинити" : "Змінити")
                        .padding(.horizontal)
                        .onTapGesture {
                            isEdit.toggle()
                            // Просто оновлюємо масив, не очищаючи його
                            currentCategoriesLocal = filteredAndSortedCategories()
                        }
                }
            }
            
            Text(buildCategoryPath(for: parent))
                .font(.title3)
                .padding()
            
            Divider()
            
            List {
                if parent == nil {
                    HStack {
                        Text("Без Категорії")
                            .padding()
                        Spacer()
                        Text("›").padding()
                    }
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                    .onTapGesture {
                        if let model = itemViewModel {
                            model.setCategory(nil)
                            Coordinator.shared.go(.itemEdit(model: model))
                        } else if let model = transactionViewModel {
                            Coordinator.shared.go(.itemBuy(category: nil, model: model))
                        } else {
                            Coordinator.shared.go(.productsList(of: nil), isNeedHistory: true)
                        }
                    }
                }
                
                ForEach(currentCategories, id: \.id) { category in
                    HStack {
                        Text(category.name).padding()
                        Spacer()
                        Text("›").padding()
                    }
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                    .onTapGesture { handleCategoryTap(category) }
                }
                .onMove(perform: isEdit ? move : nil)
                
                if isEdit {
                    HStack {
                        Spacer()
                        Text("➕").padding()
                        Spacer()
                    }
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                    .onTapGesture {
                        Coordinator.shared.go(.categoryCreate(parent), isNeedHistory: true)
                    }
                }
            }
        }
        .onAppear { currentCategoriesLocal = filteredAndSortedCategories() }
        .onChange(of: allCategories) { currentCategoriesLocal = filteredAndSortedCategories() }
        .onChange(of: parent?.id) { currentCategoriesLocal = filteredAndSortedCategories() }
    }
    
    // MARK: - Move
    private func move(from source: IndexSet, to destination: Int) {
        guard !currentCategoriesLocal.isEmpty else { return }
        let safeDestination = min(destination, currentCategoriesLocal.count)
        currentCategoriesLocal.move(fromOffsets: source, toOffset: safeDestination)
        
        var didChange = false
        for (index, category) in currentCategoriesLocal.enumerated() {
            if category.sortOrder != index {
                category.sortOrder = index
                didChange = true
            }
        }
        
        if didChange {
            do { try context.save() }
            catch { print("Error saving categories order: \(error)") }
        }
    }
    
    // MARK: - Tap Handler
    private func handleCategoryTap(_ category: Category) {
        let hasChildren = allCategories.contains { $0.parentCategory?.id == category.id }
        
        if let model = itemViewModel {
            model.setCategory(category)
            if hasChildren { Coordinator.shared.go(.categorySelect(category, model: model)) }
            else { Coordinator.shared.go(.itemEdit(model: model), isNeedResetHistory: true) }
        } else if let model = transactionViewModel {
            if hasChildren { Coordinator.shared.go(.categorySelect(category, model: model)) }
            else if category.hasItems { Coordinator.shared.go(.itemBuy(category: category, model: model)) }
            else { Coordinator.shared.go(.categoryEmpty(category), isNeedHistory: true) }
        } else if isEdit {
            Coordinator.shared.go(.categoryEdit(category.parentCategory, category: category))
        } else {
            if hasChildren { Coordinator.shared.go(.subCategory(category), isNeedHistory: true) }
            else if category.hasItems { Coordinator.shared.go(.productsList(of: category), isNeedHistory: true) }
            else { Coordinator.shared.go(.categoryEmpty(category), isNeedHistory: true) }
        }
    }
    
    private func buildCategoryPath(for category: Category?) -> String {
        var names: [String] = []
        var current = category
        while let cat = current {
            names.insert(cat.name, at: 0)
            current = cat.parentCategory
        }
        return names.isEmpty ? "Головна" : "Головна > " + names.joined(separator: " > ")
    }
    
    // MARK: - Ініціалізатори
    init() { self.parent = nil }
    init(parentCategory: Category) { self.parent = parentCategory }
    init(parentCategory: Category?, model: ItemViewModel?) { self.parent = parentCategory; self.itemViewModel = model }
    init(parentCategory: Category?, model: TransactionViewModel?) { self.parent = parentCategory; self.transactionViewModel = model }
}
