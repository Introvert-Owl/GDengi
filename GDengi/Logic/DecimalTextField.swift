//
//  DecimalTextField.swift
//  GDengi
//
//  Created by Ігор Захарко on 29.08.2025.
//

import SwiftUI

import SwiftUI

struct DecimalTextField: View {
    @Binding var value: Decimal
    var placeholder: String = "0.00"
    var maxFractionDigits: Int = 2
    var alignment: TextAlignment
    
    @State private var text: String = ""
    @FocusState private var isFocused: Bool
    
    var body: some View {
        TextField(placeholder, text: $text)
            .keyboardType(.decimalPad)
            .multilineTextAlignment(alignment)
            .focused($isFocused)
            .onChange(of: text) { _, newValue in
                let filtered = newValue.filteredDecimal(maxFractionDigits: maxFractionDigits)
                if filtered != newValue {
                    text = filtered
                }
                
                if let decimalValue = Decimal(string: filtered.replacingOccurrences(of: ",", with: ".")) {
                    value = decimalValue
                } else {
                    value = 0
                }
            }
            .onChange(of: isFocused) { _, focused in
                if focused, value == 0 {
                    text = ""
                }
            }
            .onAppear {
                if value != 0 {
                    text = NSDecimalNumber(decimal: value)
                        .stringValue
                        .filteredDecimal(maxFractionDigits: maxFractionDigits)
                } else {
                    text = "0"
                }
            }
    }
}
