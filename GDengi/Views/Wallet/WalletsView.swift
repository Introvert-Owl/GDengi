//
//  WalletsView.swift
//  GDengi
//
//  Created by Ігор Захарко on 04.08.2025.
//

import SwiftUI
import SwiftData


struct WalletsView: View {
    @Query private var wallets: [Wallet]
    
    var body: some View {
        
        ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20.0) {
                    if wallets.isEmpty {
                        Text("Тут будуть гаманці")
                            .padding()
                    } else {
                        ForEach(wallets) { wallet in
                            Button {
                                Coordinator.shared.go(Coordinator.Screen.walletEdit(wallet: wallet))
                            } label: {
                                WalletView(wallet: wallet)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    Button {
                        Coordinator.shared.go(Coordinator.Screen.walletCreate)
                    } label: {
                        Text("➕")
                            .padding()
                    }

            }
                .padding(.horizontal, 80)
        }
    }
}


struct WalletView: View {
    
    var wallet: Wallet
    
    var body: some View {
            VStack {
                Text(wallet.name)
                    .font(.title)
                
                Text("\(wallet.amount) €")
            }
            .padding()

        
    }
}
