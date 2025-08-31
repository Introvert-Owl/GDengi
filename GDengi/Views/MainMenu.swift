//
//  MainMenu.swift
//  GDengi
//
//  Created by Ігор Захарко on 11.07.2025.
//

import SwiftUI


struct MainMenu: View {
    
    var body: some View {
        VStack {
            
            WalletsView()
            

            HStack {
                Text("Підсумки")
                    .font(.title3)
                    .padding(.horizontal)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            
                            .fill(Color.accentColor.opacity(0.15))
                            .padding(.all, -6)
                    )
                    .onTapGesture {
                        Coordinator.shared.go(Coordinator.Screen.summary)
                    }
                    .padding(.leading)
                Spacer()
                Text("+")
                    .font(.title3)
                    .padding(.horizontal)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            
                            .fill(Color.accentColor.opacity(0.15))
                            .padding(.all, -6)
                    )
                    .onTapGesture {
                        Coordinator.shared.go(
                            .transactionCreate
                        )
                    }
                    .padding(.trailing)
            }
            .padding()
            .frame(width: 390)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(.systemGray6).opacity(0.8))
                    .padding(.horizontal, 16)
            )

            
            AllTransactionsView()
        }
    }
}
