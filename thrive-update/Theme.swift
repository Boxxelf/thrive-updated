//
//  Theme.swift
//  thrive-update
//
//  Created by Tina Jiang on 10/18/25.
//

import SwiftUI

struct ThriveTheme {
    // Primary color scheme
    static let primaryRed = Color(hex: "E2001C")
    static let deepBlue = Color(hex: "0470AD")
    static let lightBlue = Color(hex: "ACE1FF")
    static let softPink = Color(hex: "FCBEC6")
    
    // System colors
    static let backgroundColor = Color.white
    static let cardBackground = Color(hex: "F8F9FA")
    static let textPrimary = Color(hex: "2C2C54")
    static let textSecondary = Color(hex: "6C757D")
    
    // Gradients
    static let primaryGradient = LinearGradient(
        colors: [primaryRed, softPink],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let blueGradient = LinearGradient(
        colors: [deepBlue, lightBlue],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let backgroundGradient = LinearGradient(
        colors: [backgroundColor, Color(hex: "FFF8F2")],
        startPoint: .top,
        endPoint: .bottom
    )
}

// Color extension for hex support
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
