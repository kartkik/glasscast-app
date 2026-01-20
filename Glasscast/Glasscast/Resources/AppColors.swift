//
//  AppColors.swift
//  Glasscast
//
//  Created by LoreMine on 19/01/26.
//

import SwiftUI

/// App-wide color palette for Glasscast
struct AppColors {
    // MARK: - Primary Brand Color
    static let primary = Color(hex: "#13a4ec") // Cyan Blue
    static let primaryDark = Color(hex: "#0f89c7")
    static let primaryLight = Color(hex: "#3db5f0")
    
    // MARK: - Background Colors
    static let backgroundDark = Color(hex: "#101c22") // Deep blue-black
    static let backgroundMid1 = Color(hex: "#1e1b4b") // Deep indigo
    static let backgroundMid2 = Color(hex: "#312e81") // Royal purple
    
    // MARK: - Glass Effect Colors
    static let glassTint = Color.white.opacity(0.05)
    static let glassBorder = Color.white.opacity(0.1)
    static let glassHighlight = Color.white.opacity(0.08)
    static let glassShadow = Color.black.opacity(0.37)
    static let glassInputBg = Color.white.opacity(0.03)
    static let glassInputBorder = Color.white.opacity(0.08)
    static let glassInputFocusBg = Color.white.opacity(0.06)
    
    // MARK: - Text Colors
    static let textPrimary = Color.white
    static let textSecondary = Color.white.opacity(0.7)
    static let textTertiary = Color.white.opacity(0.6)
    static let textQuaternary = Color.white.opacity(0.4)
    static let textPlaceholder = Color.white.opacity(0.3)
    
    // MARK: - UI Element Colors
    static let iconDefault = Color.white.opacity(0.4)
    static let divider = Color.white.opacity(0.1)
}

// MARK: - Color Extension for Hex Support
extension Color {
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
            (a, r, g, b) = (255, 0, 0, 0)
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
