//
//  TransactionView.swift
//  GDengi
//
//  Created by Ігор Захарко on 08.07.2025.
//

import SwiftUI


struct TransactionView: View {
    
    var transaction: Transaction
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(transaction.details)
                    .font(.headline)
                
//                Text(transaction.date.formatted(date: .abbreviated, time: .shortened))
//                    .font(.caption)
//                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text("\(transaction.totalPrice) €")
                .font(.headline)
                .foregroundStyle(transaction.type == .income ? .green : .primary)
        }
        .padding()
        .frame(width: 350, height: 50)
        .background(Color.gray.opacity(0.1))
        .cornerRadius(10)
    }
}
