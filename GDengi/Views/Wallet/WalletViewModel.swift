//
//  WalletViewModel.swift
//  GDengi
//
//  Created by Ігор Захарко on 07.08.2025.
//
import Foundation
import SwiftData


@MainActor
class WalletViewModel: ObservableObject {
    @Published var name: String
    @Published var amount: String
    var isEdit: Bool

    private var existingWallet: Wallet? // <- Зберігаємо оригінальний гаманець
    
    var amountDecimal: Decimal {
        Decimal(string: amount.replacingOccurrences(of: ",", with: ".")) ?? 0
    }

    // MARK: - Init for create new
    init() {
        self.name = ""
        self.amount = ""
        self.isEdit = false
        self.existingWallet = nil
    }

    // MARK: - Init for edit
    init(walletForEdit: Wallet) {
        self.name = walletForEdit.name
        self.amount = "\(walletForEdit.amount)"
        self.isEdit = true
        self.existingWallet = walletForEdit
    }

    // MARK: - Save Wallet
    func saveWallet(using context: ModelContext) {
        if let walletToUpdate = existingWallet {
            walletToUpdate.name = name
            walletToUpdate.amount = amountDecimal
        } else {
            let newWallet = Wallet(name: name, amount: amountDecimal)
            context.insert(newWallet)
        }

        do {
            try context.save()
        } catch {
            print("❌ Помилка при збереженні гаманця: \(error.localizedDescription)")
        }
    }

    // MARK: - Delete Wallet
    func deleteWallet(using context: ModelContext) {
        guard let walletToDelete = existingWallet else {
            print("⚠️ Немає гаманця для видалення")
            return
        }

        context.delete(walletToDelete)

        do {
            try context.save()
        } catch {
            print("❌ Помилка при видаленні гаманця: \(error.localizedDescription)")
        }
    }
}
