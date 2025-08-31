//
//  StateManager.swift
//  GDengi
//
//  Created by Ігор Захарко on 09.08.2025.
//

import Foundation

class StateManager: ObservableObject {
    static var shared = StateManager()
    
    var isPurchase = false
}
