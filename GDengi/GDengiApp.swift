//
//  GDengiApp.swift
//  GDengi
//
//  Created by Ігор Захарко on 21.12.2024.
//

import SwiftUI
import SwiftData

@main
struct GDengiApp: App {

    
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Category.self, Wallet.self, Item.self, Transaction.self])

    }
}
