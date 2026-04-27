//
//  InsightViewModel.swift
//  Insights
//
//  Created by Jeevitha S on 26/04/2026.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class StabilitySummaryViewModel: ObservableObject {
    @Published var score: Int = 78
}

final class BodyMetabolicViewModel: ObservableObject {
    @Published var mode: Mode = .monthly

    enum Mode: String, CaseIterable {
        case monthly = "Monthly"
        case weekly = "Weekly"
    }

    struct WeightPoint: Identifiable {
        let id = UUID()
        let month: String
        let value: Double
    }

    let points: [WeightPoint] = [
        .init(month: "Jan", value: 33),
        .init(month: "Feb", value: 49),
        .init(month: "Mar", value: 36),
        .init(month: "Apr", value: 74),
        .init(month: "May", value: 58)
    ]
}

final class CycleTrendsViewModel: ObservableObject {
    @Published var days = [28, 30, 28, 32, 28, 28]
    let months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"]
}

final class BodySignalsViewModel: ObservableObject {
    struct Slice: Identifiable {
        let id = UUID()
        let name: String
        let value: Double
        let color1: Color
        let color2: Color
        let label: String
    }

    @Published var slices: [Slice] = [
        .init(name: "Bloating", value: 31, color1: Color(hex: "#B4A8DA"), color2: Color(hex: "#F5F2FF"), label: "31%\nBloating"),
        .init(name: "Fatigue", value: 21, color1: Color(hex: "#E99597"), color2: Color(hex: "#FFE4E4"), label: "21%\nFatigue"),
        .init(name: "Acne", value: 17, color1: Color(hex: "#ECFFF9"), color2: Color(hex: "#6E8C82"), label: "17%\nAcne"),
        .init(name: "Mood", value: 30, color1: Color(hex: "#F4C3C4"), color2: Color(hex: "#FFF1F1"), label: "30%\nMood")
    ]
}

final class LifestyleImpactViewModel: ObservableObject {
    let rows = ["Sleep", "Hydration", "Caffeine", "Exercise"]
    let values: [[Double]] = [
        [0.72, 0.66, 0.44, 0.56, 0.78, 0.71, 0.52, 0.00, 0.00],
        [0.35, 0.84, 0.48, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00],
        [0.59, 0.62, 0.55, 0.41, 0.74, 0.92, 0.00, 0.00, 0.00],
        [0.46, 0.39, 0.44, 0.37, 0.00, 0.00, 0.00, 0.00, 0.00]
    ]

    func color(for value: Double) -> Color {
        if value == 0 { return Color.black.opacity(0.06) }
        if value > 0.8 { return AppColor.green.opacity(0.85) }
        if value > 0.6 { return AppColor.lavender1.opacity(0.8) }
        if value > 0.45 { return AppColor.pink.opacity(0.9) }
        return AppColor.lavender2.opacity(0.9)
    }
}
