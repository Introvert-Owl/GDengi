//
//  CustomTabBarView.swift
//  GDengi
//
//  Created by Ігор Захарко on 04.08.2025.
//

import SwiftUI

struct TopBarView: View {
    var onSave: (() -> Void)?
    var onBack: (() -> Void)?
    var onDelete: (() -> Void)?
    var isSaveDisabled: Bool = false
    var isEdit: Bool = false
    
    var body: some View {
        ZStack {
            HStack {
                if let onSave = onSave {
                    Button("Зберегти") {
                        onSave()
                    }
                    .buttonStyle(PlainButtonStyle())
                    .disabled(isSaveDisabled)
                    .opacity(isSaveDisabled ? 0.5 : 1.0)
                }
                
                Spacer()
                
                if let onBack = onBack {
                    Button("Назад") {
                        onBack()
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding()
            
            if isEdit, let onDelete = onDelete {
                Button("Видалити") {
                    onDelete()
                }
                .padding()
                .buttonStyle(PlainButtonStyle())
                .foregroundColor(.red)
            }
        }
    }
}

enum Tab {
    case main, products, list
}

struct CustomTabBarView: View {
    @ObservedObject var coordinator = Coordinator.shared
    var selectedTab: Tab { coordinator.selectedTab }

    var body: some View {
        HStack(spacing: 40) {
            TabButton(icon: "creditcard", label: "Огляд", isSelected: selectedTab == .main) {
                Coordinator.shared.go(Coordinator.Screen.main)
                coordinator.selectedTab = .main
            }
            .frame(width: 80)
            TabButton(icon: "cube.box", label: "Товари", isSelected: selectedTab == .products) {
                Coordinator.shared.go(Coordinator.Screen.superCategory)
                coordinator.selectedTab = .products
            }
            .frame(width: 80)
            TabButton(icon: "checklist", label: "Покупки", isSelected: selectedTab == .list) {
                Coordinator.shared.go(Coordinator.Screen.shoppingList)
                coordinator.selectedTab = .list
            }
            .frame(width: 80)

        }
        .padding(.horizontal, 30)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemGray6))
                .padding(.horizontal, 16)
        )
    }
    
    
    struct TabButton: View {
        let icon: String
        let label: String
        let isSelected: Bool
        let action: () -> Void

        var body: some View {
            Button(action: action) {
                VStack(spacing: 4) {
                    Image(systemName: icon)
                        .font(.system(size: 20, weight: .semibold))
                    Text(label)
                        .font(.caption)
                }
                .frame(width: 80, height: 60)
//                .padding(.vertical, 10)
//                .padding(.horizontal, 12)
                .foregroundColor(Color.primary)
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        
                        .fill(isSelected ? Color.accentColor.opacity(0.15) : Color.clear)
                        .padding(.all, -6)
                )
            }
            .buttonStyle(PlainButtonStyle()) // Вимикає стандартний стиль (синій)
        }
    }
}
