//
//  ItemEditView.swift
//  GDengi
//
//  Created by Ігор Захарко on 08.08.2025.
//

import SwiftUI


struct ItemEditView: View {
    @Environment(\.modelContext) private var context
    @StateObject private var viewModel: ItemViewModel
    
    private var isSaveDisabled: Bool {
        viewModel.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
        viewModel.priceString.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    var body: some View {
        VStack(spacing: 25) {
            TopBarView(
                onSave: {
                    viewModel.priceString = viewModel.priceString.filteredDecimal()
                    viewModel.save(using: context)
                    Coordinator.shared.back()
                },
                onBack: { Coordinator.shared.back() },
                onDelete: {
                    viewModel.delete(using: context)
                    Coordinator.shared.back()
                },
                isSaveDisabled: isSaveDisabled,
                isEdit: viewModel.isEdit
            )
            
            VStack {
                Text("Категорія")
                Text(viewModel.category?.name ?? "Без категорії")
                    .frame(width: 300, height: 50)
                    .background(RoundedRectangle(cornerRadius: 12).stroke(Color.gray))
                    .onTapGesture {
                        Coordinator.shared.go(
                            .categorySelect(nil, model: viewModel),
                            isNeedHistory: true
                        )
                    }
            }
            
            VStack {
                Text("Назва")
                TextField("...", text: $viewModel.name)
                    .multilineTextAlignment(.center)
                    .frame(width: 300, height: 50)
                    .background(RoundedRectangle(cornerRadius: 12).stroke(Color.gray))
            }
            
            VStack {
                Text("Ціна")
                TextField("0.00", text: $viewModel.priceString)
                    .keyboardType(.decimalPad)
                    .multilineTextAlignment(.center)
                    .frame(width: 300, height: 50)
                    .background(RoundedRectangle(cornerRadius: 12).stroke(Color.gray))
                    .onChange(of: viewModel.priceString) { _, newValue in
                        viewModel.priceString = newValue.filteredDecimal()
                    }
            }
            
            VStack {
                Text("Од. виміру")
                Picker("", selection: $viewModel.unit) {
                    ForEach(UnitType.allCases, id: \.self) { type in
                        Text(type.rawValue).tag(type)
                    }
                }
                .pickerStyle(WheelPickerStyle())
                .frame(width: 300, height: 50)
                .background(RoundedRectangle(cornerRadius: 12).stroke(Color.gray))
            }
            
            Spacer()
        }
    }
    
    init(category: Category?) {
        _viewModel = StateObject(wrappedValue: ItemViewModel(category: category))
    }
    
    init(item: Item) {
        _viewModel = StateObject(wrappedValue: ItemViewModel(item: item))
    }
        init(model: ItemViewModel) {
            _viewModel = StateObject(wrappedValue: ItemViewModel(viewModel: model))
        }
}
