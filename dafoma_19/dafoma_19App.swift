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
    
    var body: some Scene {
        WindowGroup {
            if showOnboarding {
                WelcomeView(showOnboarding: $showOnboarding)
            } else {
                ContentView()
            }
        }
    }
}
