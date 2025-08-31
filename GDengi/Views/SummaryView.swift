//
//  SummaryView.swift
//  GDengi
//
//  Created by Ігор Захарко on 05.08.2025.
//

import SwiftUI


struct SummaryView: View {
    var body: some View {
        VStack {
            Text("Тут будуть підсумки по витратах за весь час")
            Text("Назад")
                .padding()
                .onTapGesture {
                    Coordinator.shared.back()
                }
        }
    }
}
