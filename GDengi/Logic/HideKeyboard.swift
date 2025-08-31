//
//  HideKeyboard.swift
//  GDengi
//
//  Created by Ігор Захарко on 09.08.2025.
//
import SwiftUI

extension View {
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder),
                                        to: nil, from: nil, for: nil)
    }
}
