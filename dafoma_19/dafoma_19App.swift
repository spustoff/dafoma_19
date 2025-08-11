//
//  TigerBlazersApp.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI

@main
struct TigerBlazersApp: App {
    @State private var showOnboarding = true
    @StateObject private var themeManager = ThemeManager()
    
    var body: some Scene {
        WindowGroup {
            if showOnboarding {
                WelcomeView(showOnboarding: $showOnboarding)
                    .environmentObject(themeManager)
                    .preferredColorScheme(themeManager.colorScheme)
            } else {
                ContentView()
                    .environmentObject(themeManager)
                    .preferredColorScheme(themeManager.colorScheme)
            }
        }
    }
}
