//
//  BottomTabs.swift
//  Insights
//
//  Created by Jeevitha S on 26/04/2026.
//

import SwiftUI

struct BottomTabs: View {
    var body: some View {
        HStack {
            HStack {
                tabItem("house.fill", "Home", false)
                Spacer()
                tabItem("clock.arrow.circlepath", "Track", false)
                Spacer()
                tabItem("chart.bar.fill", "Insights", true)
                Spacer()
                Circle()
                    .fill(.white)
                    .frame(width: 42, height: 42)
                    .overlay {
                        Image(systemName: "plus")
                            .font(.dmSans(.semibold, size: 18))
                            .foregroundStyle(AppColor.textSecondary)
                    }
                    .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(AppColor.tab.opacity(0.98))
                    .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: -2)
            )
        }
        .padding(.horizontal, 12)
        .padding(.bottom, 10)
    }

    private func tabItem(_ icon: String, _ title: String, _ isActive: Bool) -> some View {
        VStack(spacing: 3) {
            Image(systemName: icon)
                .font(.dmSans(.semibold, size: 16))
            Text(title)
                .font(.dmSans(.medium, size: 10))
        }
        .foregroundStyle(isActive ? AppColor.textPrimary : AppColor.textSecondary)
    }
}


#Preview {
    BottomTabs()
}
