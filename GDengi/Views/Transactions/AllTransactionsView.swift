//
//  AllTransactionsView.swift
//  GDengi
//
//  Created by Ігор Захарко on 04.08.2025.
//

//import SwiftUI
//import SwiftData
//
//
//struct AllTransactionsView: View {
//    @Query(sort: \Transaction.date, order: .reverse) var transactions: [Transaction] // автоматично підтягує збережені транзакції
//    
//    var body: some View {
//        ScrollView(showsIndicators: false) {
//            VStack(alignment: .leading, spacing: 8) {
//                if transactions.isEmpty {
//                    Text("Немає транзакцій")
//                        .foregroundColor(.secondary)
//                        .padding()
//                } else {
//                    ForEach(transactions) { transaction in
//                        TransactionView(transaction: transaction)
//                        .onTapGesture {
//                            Coordinator.shared.go(
//                                .transactionInfo(of: transaction)
//                            )
//                        }
//
//
//                    }
//                }
//            }
//            .padding(.bottom, 100)
//        }
//    }
//}


import SwiftUI
import SwiftData

struct AllTransactionsView: View {
    @Query(sort: \Transaction.date, order: .reverse) var transactions: [Transaction]

    // Групуємо транзакції за датою (без часу)
    private var groupedTransactions: [Date: [Transaction]] {
        let calendar = Calendar.current
        return Dictionary(grouping: transactions) { transaction in
            calendar.startOfDay(for: transaction.date)
        }
    }

    // Для сортування ключів у зворотному порядку
    private var sortedDates: [Date] {
        groupedTransactions.keys.sorted(by: >)
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                if transactions.isEmpty {
                    Text("Немає транзакцій")
                        .foregroundColor(.secondary)
                        .padding()
                } else {
                    ForEach(sortedDates, id: \.self) { date in
                        VStack(alignment: .center, spacing: 8) {
                            Text(date, style: .date) // можна кастомно форматувати
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .padding(.horizontal)
                            
                            ForEach(groupedTransactions[date] ?? []) { transaction in
                                TransactionView(transaction: transaction)
                                    .onTapGesture {
                                        Coordinator.shared.go(
                                            .transactionInfo(of: transaction)
                                        )
                                    }
                            }
                        }
                    }
                }
            }
            .padding(.bottom, 100)
        }
    }
}
