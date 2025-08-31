//
//  WalletEditView.swift
//  GDengi
//
//  Created by Ігор Захарко on 07.08.2025.
//

import SwiftUI
import SwiftData

struct WalletEditView: View {
    @Environment(\.modelContext) private var context
    @StateObject private var viewModel: WalletViewModel
    
    // Локальна змінна для текстового поля
    @State private var amountInput: String = ""
    
    private var isSaveDisabled: Bool {
        viewModel.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
        amountInput.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    var body: some View {
        ZStack {
            // Фон для приховування клавіатури
            Color.clear
                .contentShape(Rectangle())
                .onTapGesture {
                    hideKeyboard()
                }
            
            VStack {
                TopBarView(
                    onSave: {
                        // Фільтруємо перед збереженням
                        viewModel.amount = amountInput.filteredDecimal()
                        viewModel.saveWallet(using: context)
                        Coordinator.shared.back()
                    },
                    onBack: {
                        Coordinator.shared.back()
                    },
                    onDelete: {
                        viewModel.deleteWallet(using: context)
                        Coordinator.shared.back()
                    },
                    isSaveDisabled: isSaveDisabled,
                    isEdit: viewModel.isEdit
                )
                
                Text("Назва гаманця")
                    .padding(.top)
                TextField("...", text: $viewModel.name)
                    .multilineTextAlignment(.center)
                    .frame(width: 250, height: 50)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray, lineWidth: 1)
                    )
                    .padding(.bottom, 25)
                
                Text("Поточний баланс")
                TextField("0.00", text: $amountInput)
                    .keyboardType(.decimalPad)
                    .multilineTextAlignment(.center)
                    .frame(width: 250, height: 50)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray, lineWidth: 1)
                    )
                    .onAppear {
                        // Синхронізуємо початкове значення
                        amountInput = viewModel.amount
                    }
                    .onChange(of: amountInput) { oldValue, newValue in
                        let filtered = newValue.filteredDecimal()
                        if filtered != newValue {
                            amountInput = filtered
                        }
                    }
                
                Spacer()
            }
        }
    }
    
    // MARK: - Ініціалізатори
    init() {
        _viewModel = StateObject(wrappedValue: WalletViewModel())
    }
    
    init(wallet: Wallet) {
        _viewModel = StateObject(wrappedValue: WalletViewModel(walletForEdit: wallet))
    }
}
