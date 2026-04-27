//
//  AppColor.swift
//  Insights
//
//  Created by Jeevitha S on 26/04/2026.
//

import Foundation
import SwiftUI

enum AppColor {
    static let bg = Color(hex: "#F5FAF9")
    static let card = Color(hex: "#F5F7F7")
    static let textPrimary = Color(hex: "#22252B")
    static let textSecondary = Color(hex: "#8A8F97")
    static let muted = Color(hex: "#CDD3D6")

    static let navFill1 = Color(hex: "#B4A8DA")
    static let navFill2 = Color(hex: "#DCD9E7")
    
    static let lavender1 = Color(hex: "#E6E0FB")
    static let lavender2 = Color(hex: "#E8A3A8")

    static let plum = Color(hex: "#6C5CA7")
    static let green = Color(hex: "#5E8E80")
    static let coral = Color(hex: "#E8A3A8")
    static let pink = Color(hex: "#EFB4BB")
    static let mint = Color(hex: "#A6C6BE")

    static let tab = Color(hex: "#F1F3F2")
}

extension Color {
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch cleaned.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
