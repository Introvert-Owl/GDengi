//
//  EmptyCategoryView.swift
//  GDengi
//
//  Created by Ігор Захарко on 08.08.2025.
//

import SwiftUI


struct EmptyCategoryView: View {
    
    var category: Category
    
    var body: some View {
        VStack {
            // MARK: - Верхній бар
            HStack {
                Text("Назад")
                    .padding(.horizontal)
                    .onTapGesture {
                        Coordinator.shared.back()
                    }
                
                Spacer()
                
            }
            
            // MARK: - Назва поточної категорії
            Text(category.name)
                .font(.title3)
                .padding()
            
            Divider()
            
            
            
            HStack {
                Text("Створити підкатегорію")
                    .padding()
                Spacer()
                Text("›")
                    .padding()
            }
            .background(Color.gray.opacity(0.1))
            .cornerRadius(8)
            .padding(.horizontal, 40)
            .padding(.top, 45)
            .padding(.bottom, 15)
            .onTapGesture {
                Coordinator.shared.go(
                    .categoryCreate(category)
                )
            }
            
            HStack {
                Text("Створити товар")
                    .padding()
                Spacer()
                Text("›")
                    .padding()
            }
            .background(Color.gray.opacity(0.1))
            .cornerRadius(8)
            .padding(.horizontal, 40)
            .onTapGesture {
                Coordinator.shared.go(
                    .itemCreate(category: category)
                )
            }
            Spacer()
        }
    }
}
