//
//  CategoryEditView.swift
//  GDengi
//
//  Created by Ігор Захарко on 05.08.2025.
//

import SwiftUI
import SwiftData



import SwiftUI
import SwiftData

struct CategoryEditView: View {
    @Environment(\.modelContext) private var context
    
    @State private var name: String = ""
    @State private var selectedParent: Category?
    @State private var categoryList: [Category] = []
    
    let isEdit: Bool
    var categoryToEdit: Category?
    
    private var isSaveDisabled: Bool {
        name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    var body: some View {
        VStack {
            TopBarView(
                onSave: {
                    if isEdit, let categoryToEdit {
                        // Редагування існуючої
                        categoryToEdit.name = name
                        categoryToEdit.parentCategory = selectedParent
                    } else {
                        // Створення нової
                        let newCategory = Category(name: name, sortOrder: 0)
                        newCategory.parentCategory = selectedParent
                        context.insert(newCategory)
                    }
                    
                    try? context.save()
                    Coordinator.shared.back()
                },
                onBack: {
                    Coordinator.shared.back()
                },
                onDelete: {
                    if let categoryToEdit {
                        context.delete(categoryToEdit)
                        try? context.save()
                    }
                    Coordinator.shared.back()
                },
                isSaveDisabled: isSaveDisabled,
                isEdit: isEdit
            )
            
            VStack {
                Text("Батьківська категорія")
                Picker("Батьківська категорія", selection: $selectedParent) {
                    Text("— Нема —").tag(nil as Category?)
                    ForEach(categoryList) { category in
                        Text(category.name).tag(category as Category?)
                    }
                }
                .pickerStyle(WheelPickerStyle())
                .frame(width: 250, height: 150)
                .clipped()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray, lineWidth: 1)
                )
                .padding(.bottom)
                
                Text("Назва")
                TextField("...", text: $name)
                    .multilineTextAlignment(.center)
                    .frame(width: 250, height: 50)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray, lineWidth: 1)
                    )
                
                Spacer()
            }
            .onAppear {
                fetchCategories()
                if isEdit, let categoryToEdit {
                    name = categoryToEdit.name
                    selectedParent = categoryToEdit.parentCategory
                }
            }
        }
    }
    
    private func fetchCategories() {
        let descriptor = FetchDescriptor<Category>(
            sortBy: [SortDescriptor(\.sortOrder)]
        )
        if let fetched = try? context.fetch(descriptor) {
            if let categoryToEdit {
                categoryList = fetched.filter { $0.id != categoryToEdit.id }
            } else {
                categoryList = fetched
            }
        }
    }
    
    // Init для створення
    init(parent: Category? = nil) {
        self.isEdit = false
        self.categoryToEdit = nil
        self._selectedParent = State(initialValue: parent)
    }
    
    // Init для редагування
    init(parent: Category?, categoryForEdit: Category) {
        self.isEdit = true
        self.categoryToEdit = categoryForEdit
        self._selectedParent = State(initialValue: parent)
    }
}

