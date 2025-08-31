//
//  ItemBuyView.swift
//  GDengi
//
//  Created by Ігор Захарко on 11.08.2025.
//
import SwiftUI

import SwiftUI

struct ItemBuyView: View {
    @Binding var item: TransactionItem
    var onDelete: () -> Void
    
    //    var totalAmount: Decimal { item.price * Decimal(item.unit.count) }
    
    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                
                Text("\(item.name)")
                    .font(.title3)
                    .lineLimit(1)
                    .truncationMode(.tail)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.horizontal, 30)
                
                HStack {
                    
                    Spacer()
                    
                    Button(action: onDelete) {
                        Image(systemName: "trash")
                            .foregroundColor(.gray)
                    }
                }
            }
            .padding(.top, -8)
            
            HStack {
                HStack {
                    Button(action: {
                        if item.unit.count > 1 {
                            item.unit.count -= 1
                        }
                    }) {
                        Text("–")
                            .font(.title2)
                            .frame(width: 30, height: 30)
                            .foregroundColor(.blue)
                    }
                    
                    
                    
                    Text("\(Int(item.unit.count)) \(item.unit.type.rawValue)")
                        .frame(width: 40)
                        .multilineTextAlignment(.center)
                    
                    
                    
                    Button(action: {
                        item.unit.count += 1
                    }) {
                        Text("+")
                            .font(.title2)
                            .frame(width: 30, height: 30)
                            .foregroundColor(.blue)
                    }
                }
                .frame(width: 120, height: 40)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                )
                
                Spacer()
                
                DecimalTextField(value: $item.price, alignment: .trailing)
                    .padding(.horizontal, 10)
                    .frame(width: 120, height: 40)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray, lineWidth: 1)
                    )
            }
        }
        .padding(.horizontal)
    }
}


