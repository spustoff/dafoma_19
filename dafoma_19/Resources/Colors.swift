//
//  Colors.swift
//  TigerBlazers
//
//  Created by Вячеслав on 8/7/25.
//

import SwiftUI

extension Color {
    // Primary brand colors
    static let tigerRed = Color(hex: "#ae2d27")
    static let warmBeige = Color(hex: "#dfb492")
    static let goldenYellow = Color(hex: "#ffc934")
    
    // Interactive colors
    static let vibrantGreen = Color(hex: "#1ed55f")
    static let brightYellow = Color(hex: "#ffff03")
    static let alertRed = Color(hex: "#eb262f")
    
    // Additional UI colors
    static let backgroundPrimary = Color(.systemBackground)
    static let backgroundSecondary = Color(.secondarySystemBackground)
    static let textPrimary = Color(.label)
    static let textSecondary = Color(.secondaryLabel)
    static let cardBackground = Color(.systemBackground)
    static let divider = Color(.separator)
    
    // Adventure activity colors
    static let hikingGreen = Color(hex: "#2d7d32")
    static let cyclingBlue = Color(hex: "#1976d2")
    static let skiingWhite = Color(hex: "#f5f5f5")
    static let waterBlue = Color(hex: "#0288d1")
    static let climbingOrange = Color(hex: "#f57c00")
    
    // Initialize color from hex string
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Gradient Colors
extension LinearGradient {
    static let tigerGradient = LinearGradient(
        gradient: Gradient(colors: [Color.tigerRed, Color.goldenYellow]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let adventureGradient = LinearGradient(
        gradient: Gradient(colors: [Color.vibrantGreen, Color.brightYellow]),
        startPoint: .leading,
        endPoint: .trailing
    )
    
    static let backgroundGradient = LinearGradient(
        gradient: Gradient(colors: [Color.warmBeige.opacity(0.3), Color.backgroundPrimary]),
        startPoint: .top,
        endPoint: .bottom
    )
}

// MARK: - Theme Protocol
protocol Theme {
    var primaryColor: Color { get }
    var secondaryColor: Color { get }
    var accentColor: Color { get }
    var backgroundColor: Color { get }
    var textColor: Color { get }
}

struct TigerBlazersTheme: Theme {
    let primaryColor = Color.tigerRed
    let secondaryColor = Color.warmBeige
    let accentColor = Color.goldenYellow
    let backgroundColor = Color.backgroundPrimary
    let textColor = Color.textPrimary
}