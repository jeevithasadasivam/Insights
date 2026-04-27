//
//  ContentView.swift
//  Insights
//
//  Created by Jeevitha S on 26/04/2026.
//

import SwiftUI
struct ContentView: View {
    var body: some View {
        ZStack(alignment: .bottom) {
            AppColor.bg.ignoresSafeArea()
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 14) {
                    NavigationView()
                    StabilitySummaryCard()
                    CycleTrendsCard()
                    BodyMetabolicCard()
                    BodySignalsCard()
                    LifestyleImpactCard()
                    Color.clear.frame(height: 94)
                }
                .padding(.horizontal, 12)
                .padding(.top, 6)
            }
            .overlay(alignment: .bottom) { BottomTabs() }
            
        }
    }
}

#Preview {
    ContentView()
}

