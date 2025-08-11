//
//  ThemeManager.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI
import Combine

class ThemeManager: ObservableObject {
    @Published var isDarkMode: Bool = false {
        didSet {
            UserDefaults.standard.set(isDarkMode, forKey: "isDarkMode")
        }
    }
    
    init() {
        self.isDarkMode = UserDefaults.standard.bool(forKey: "isDarkMode")
    }
    
    func toggleTheme() {
        isDarkMode.toggle()
    }
    
    var colorScheme: ColorScheme {
        return isDarkMode ? .dark : .light
    }
}
