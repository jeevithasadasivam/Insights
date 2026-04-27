//
//  InsightModel.swift
//  Insights
//
//  Created by Jeevitha S on 26/04/2026.
//

import Foundation
import SwiftUI

struct RevenuePoint: Identifiable {
    let id = UUID()
    let month: String
    let revenue: Double
}

struct OrderPoint: Identifiable {
    let id = UUID()
    let day: String
    let orders: Int
}

struct TrafficPoint: Identifiable {
    let id = UUID()
    let day: String
    let visits: Int
}

struct CategoryShare: Identifiable {
    let id = UUID()
    let category: String
    let value: Double
    let color: Color
}

struct StabilityPoint: Identifiable {
    let id = UUID()
    let month: String
    let middle: Double
    let upper: Double
    let lower: Double   
}
