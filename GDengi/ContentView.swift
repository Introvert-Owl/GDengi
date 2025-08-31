//
//  ContentView.swift
//  GDengi
//
//  Created by Ігор Захарко on 21.12.2024.
//

import SwiftUI
import SwiftData


struct ContentView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Category.sortOrder) private var categories: [Category]
    
    @StateObject var screen = Coordinator.shared
    
    // Щоб відслідковувати жест
    @State private var dragOffset: CGFloat = 0
    
    var body: some View {
        ZStack {
            screen.current.view()
            VStack {
                Spacer()
                CustomTabBarView()
            }
        }
        .contentShape(Rectangle()) // дозволяє ловити жести по всій площі
        .gesture(
            DragGesture()
                .onChanged { value in
                    // Свайп почався в межах 20pt від лівого краю
                    if value.startLocation.x < 20 {
                        dragOffset = value.translation.width
                    }
                }
                .onEnded { value in
                    if value.startLocation.x < 20 && value.translation.width > 80 {
                        // Якщо свайп вправо досить довгий
                        screen.back()
                    }
                    dragOffset = 0
                }
        )
    }
}

#Preview {
    ContentView()
}
