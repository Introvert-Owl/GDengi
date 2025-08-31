//
//  EmptyBuyField.swift
//  GDengi
//
//  Created by Ігор Захарко on 13.08.2025.
//

import SwiftUI


struct EmptyBuyField: View {
    @Binding var item: TransactionItem
    
    var body: some View {
        VStack {
            Text("Сума")
            
            DecimalTextField(value: $item.price, alignment: .center)
                .padding()
                .frame(width: 300, height: 50)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray)
                )
                .cornerRadius(8)
        }
    }
}
