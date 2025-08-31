//
//  TransactionEditView.swift
//  GDengi
//
//  Created by Ігор Захарко on 11.08.2025.
//

import SwiftUI
import SwiftData

struct TransactionEditView: View {
    @Environment(\.modelContext) private var context
    @StateObject private var viewModel: TransactionViewModel
    
    @Query(sort: \Wallet.name) private var wallets: [Wallet] // отримуємо всі гаманці
    
    private var isSaveDisabled: Bool {
        viewModel.details.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    

    
    var body: some View {
        
        VStack {
            TopBarView(
                onSave: {
                    Coordinator.shared.go(.main, isNeedResetHistory: true)
                    viewModel.save(using: context)

                },
                onBack: { Coordinator.shared.go(.main, isNeedResetHistory: true) },
                onDelete: {
                    Coordinator.shared.go(.main, isNeedResetHistory: true)
                    viewModel.delete(using: context)

                },
                isSaveDisabled: isSaveDisabled,
                isEdit: viewModel.isEdit
            )
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 15) {
                    
                    HStack(spacing: 10) {
                        // Тип транзакції
                        VStack {
                            Button {
                                viewModel.type.next()
                            } label: {
                                Text(viewModel.type.rawValue)
                                
                                    .frame(width: 145, height: 50)
                                    .background(RoundedRectangle(cornerRadius: 12).stroke(Color.gray))
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                        }
                        
                        
                        // Дата
                        VStack {
                            DatePicker("", selection: $viewModel.date, displayedComponents: .date)
                                .labelsHidden()
                                .environment(\.locale, Locale(identifier: "uk"))
                                .frame(width: 145, height: 50)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.gray)
                                )
                        }
                    }
                    
                    // Гаманець (WheelPicker)
                    VStack {
                        // MARK: - Якщо трансфер
                        if viewModel.type == .transfer {
                            Text("Трансфер")
                            HStack {
                                Text("З:")
                                    .padding(.leading)
                                Picker("Виберіть гаманець", selection: Binding(
                                    get: {
                                        viewModel.wallet.id
                                    },
                                    set: { newID in
                                        if let selectedWallet = wallets.first(where: { $0.id == newID }) {
                                            viewModel.wallet = TransactionWallet(from: selectedWallet)
                                        }
                                    }
                                )) {
                                    if wallets.isEmpty {
                                        Text("Без гаманця").tag(UUID())
                                    }
                                    ForEach(wallets, id: \.id) { wallet in
                                        Text(wallet.name).tag(wallet.id)
                                    }
                                }
                                .pickerStyle(WheelPickerStyle())
                            }
                            .frame(width: 300, height: 50)
                            .background(RoundedRectangle(cornerRadius: 12).stroke(Color.gray))
                            
                            
                            HStack {
                                Text("на:")
                                    .padding(.leading)
                                Picker("Виберіть гаманець", selection: Binding(
                                    get: {
                                        viewModel.transferWallet?.id ?? UUID() // якщо nil — тимчасовий UUID
                                    },
                                    set: { newID in
                                        if let selectedWallet = wallets.first(where: { $0.id == newID }) {
                                            viewModel.transferWallet = TransactionWallet(from: selectedWallet)
                                        }
                                    }
                                )) {
                                    if wallets.isEmpty {
                                        Text("Без гаманця").tag(UUID())
                                    }
                                    ForEach(wallets, id: \.id) { wallet in
                                        Text(wallet.name).tag(wallet.id)
                                    }
                                }
                                .pickerStyle(WheelPickerStyle())
                            }
                            .frame(width: 300, height: 50)
                            .background(RoundedRectangle(cornerRadius: 12).stroke(Color.gray))
                            .onAppear {
                                if viewModel.transferWallet == nil, let firstOtherWallet = wallets.first(where: { $0.id != viewModel.wallet.id }) {
                                    viewModel.transferWallet = TransactionWallet(from: firstOtherWallet)
                                }
                            }
                        } else {
                            Text("Гаманець")
                            Picker("Виберіть гаманець", selection: Binding(
                                get: {
                                    viewModel.wallet.id
                                },
                                set: { newID in
                                    if let selectedWallet = wallets.first(where: { $0.id == newID }) {
                                        viewModel.wallet = TransactionWallet(from: selectedWallet)
                                    }
                                }
                            )) {
                                Text("Без гаманця").tag(UUID())
                                ForEach(wallets, id: \.id) { wallet in
                                    Text(wallet.name).tag(wallet.id)
                                }
                            }
                            .pickerStyle(WheelPickerStyle())
                            .frame(width: 300, height: 50)
                            .background(RoundedRectangle(cornerRadius: 12).stroke(Color.gray))
                        }
                    }
                    
                    
                    // Деталі
                    VStack {
                        Text("Деталі")
                        TextField("...", text: $viewModel.details)
                            .multilineTextAlignment(.center)

                            .padding(10)
                            .frame(width: 300, height: 50)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.gray)
                                )
                    }

                    
                    
                    // Список товарів
                    if viewModel.hasItems {
                    ForEach($viewModel.items, id: \.id) { item in
                        ItemBuyView(item: item, onDelete: {
                            viewModel.items.removeAll(where: { $0.id == item.id})
                        })
                        .frame(width: 300, height: 100)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray)
                        )
                        .cornerRadius(8)
                        .onTapGesture {
                            //                        Coordinator.shared.go(.itemEdit(item: item), isNeedHistory: true)
                        }
                    }
                    } else if let item = $viewModel.items.first {
                        EmptyBuyField(item: item)
                    }
                    
                    // Додати новий товар
                    HStack {
                        Spacer()
                        Text("➕").foregroundColor(.blue).padding()
                        Spacer()
                    }
                    .frame(width: 300, height: 50)
//                    .background(Color.gray.opacity(0.1))
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray, lineWidth: 1)
                    )
                    .cornerRadius(8)
                    .onTapGesture {
                        Coordinator.shared.go(
                            .categorySelect(nil, model: viewModel),
                            isNeedHistory: true
                        )
                    }
                
                
                Spacer()
            }
            .onAppear {
                // якщо це нова транзакція, встановлюємо перший гаманець за замовчуванням
                if !viewModel.isEdit, let firstWallet = wallets.first {
                    viewModel.wallet = TransactionWallet(from: firstWallet)
                }
            }
        }
    }
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle()) // Щоб tap працював по всій площі
        .onTapGesture {
            hideKeyboard()
        }
    }
    
    // Ініціалізатори
    init() {
        _viewModel = StateObject(wrappedValue: TransactionViewModel(wallet: Wallet(name: "", amount: 0)))
    }
    
    init(transaction: Transaction) {
        _viewModel = StateObject(wrappedValue: TransactionViewModel(transaction: transaction))
    }
    
    init(model: TransactionViewModel) {
        _viewModel = StateObject(wrappedValue: model)
    }
}
