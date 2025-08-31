//
//  TransactionItemView.swift
//  GDengi
//
//  Created by Ігор Захарко on 22.12.2024.
//

import SwiftUI

struct TransactionItemView: View {
    var item: Item
    var priceString: String {
        String("\(item.price)")
    }
    
    var body: some View {
        HStack {
            Text("\(item.name)")
                .frame(width: 120, alignment: .leading)

            Divider()
            Text(priceString + " €")
                .frame(width: 80, alignment: .trailing)
            Divider()
            Text("›")


        }
    }
}

