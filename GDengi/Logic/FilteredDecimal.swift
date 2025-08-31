//
//  FilteredDecimal.swift
//  GDengi
//
//  Created by Ігор Захарко on 09.08.2025.
//

import SwiftUI


extension String {
    func filteredDecimal(maxFractionDigits: Int = 2) -> String {
        var result = self.replacingOccurrences(of: ",", with: ".")
        
        // Заборонити крапку як перший символ
        if result.first == "." {
            result.removeFirst()
        }
        
        // Лишаємо тільки цифри та крапку
        result = result.filter { "0123456789.".contains($0) }
        
        // Лишаємо тільки першу крапку
        if let firstDot = result.firstIndex(of: ".") {
            let beforeDot = result[..<result.index(after: firstDot)]
            let afterDot = result[result.index(after: firstDot)...]
                .replacingOccurrences(of: ".", with: "")
            result = beforeDot + afterDot
        }
        
        // Обмежуємо кількість знаків після крапки
        if let dotIndex = result.firstIndex(of: ".") {
            let end = result.index(dotIndex, offsetBy: maxFractionDigits + 1,
                                   limitedBy: result.endIndex) ?? result.endIndex
            result = String(result[..<end])
        }
        
        return result
    }
}
