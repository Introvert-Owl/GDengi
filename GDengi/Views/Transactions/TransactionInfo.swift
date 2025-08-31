//
//  TransactionInfo.swift
//  GDengi
//
//  Created by Ігор Захарко on 11.07.2025.
//

import SwiftUI


struct TransactionInfo: View {
    @State var transaction: Transaction
    var body: some View {
        VStack{
            HStack {
                Button {
                    Coordinator.shared.back()
                } label: {
                    Text("Назад")
                }
                
                Spacer()
                
                Button {
                    Coordinator.shared.go(
                        .transactionEdit(transaction: transaction)
                    )
                } label: {
                    Text("Змінити")
                }
                
            }
            .buttonStyle(PlainButtonStyle())
            .padding()
            
            
            VStack {
                Text(transaction.details)
                    .padding()
                
                Text("\(transaction.type.rawValue) \(transaction.totalPrice) €")
            }
            .offset(y: 4)
            Divider()
                .offset(y: 8)
            ScrollView(.vertical, showsIndicators: false) {
                if transaction.hasItems {
                    VStack {
                        ForEach(transaction.items) {item in
                            HStack {
                                Text(item.name)
                                
                                Spacer()
                                
                                Text("\(item.price) €")
                            }
                            .padding()
                        }
                    }
                }
            }
        } 
    }
}

