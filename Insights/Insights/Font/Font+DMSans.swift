//
//  Font+DMSans.swift
//  Insights
//
//  Created by Jeevitha S on 27/04/2026.
//

import Foundation
import SwiftUI

extension Font {
    static func dmSans(_ weight: Font.Weight = .regular, size: CGFloat) -> Font {
        let name: String
        switch weight {
        case .bold:       name = "DMSans-Bold"
        case .semibold:   name = "DMSans-SemiBold"
        case .medium:     name = "DMSans-Medium"
        default:          name = "DMSans-Regular"
        }
        return .custom(name, size: size)
    }
}

