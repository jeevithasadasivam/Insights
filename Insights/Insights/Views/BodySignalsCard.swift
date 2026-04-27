//
//  BodySignalsCard.swift
//  Insights
//
//  Created by Jeevitha S on 26/04/2026.
//

import SwiftUI
import Charts
import Combine

struct BodySignalsCard: View {
    @StateObject private var vm = BodySignalsViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Body Signals")
                .font(.dmSans(.bold, size: 16))
                .foregroundStyle(AppColor.textPrimary)
                .padding(.horizontal, 2)

            VStack(alignment: .leading, spacing: 2) {
                Text("Symptom Trends")
                    .font(.dmSans(.semibold, size: 10))
                    .foregroundStyle(AppColor.textPrimary)
                Text("Compared to last cycle")
                    .font(.dmSans(.regular, size: 14))
                    .foregroundStyle(AppColor.textSecondary)

                ZStack {
                    Chart(vm.slices) { s in
                        SectorMark(
                            angle: .value("Value", s.value),
                            innerRadius: .ratio(0.62),
                            angularInset: 0
                        )
                        .cornerRadius(4)
                        .foregroundStyle(LinearGradient(
                            colors: [s.color1, s.color2],
                            startPoint: .top,
                            endPoint: .bottom
                        ))
                    }
                    .frame(height: 250)

                    Bubble(text: "30%\nMood").offset(x: -72, y: -44)
                    Bubble(text: "31%\nBloating").offset(x: 80, y: -22)
                    Bubble(text: "17%\nAcne").offset(x: -84, y: 70)
                    Bubble(text: "21%\nFatigue").offset(x: 70, y: 78)
                }
            }
            .padding(12)
            .background(AppColor.card)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }
}

struct Bubble: View {
    let text: String

    var body: some View {
        Text(text)
            .multilineTextAlignment(.center)
            .font(.dmSans(.medium, size: 12))
            .foregroundStyle(AppColor.textPrimary)
            .padding(10)
            .background(.white.opacity(0.95))
            .clipShape(Circle())
            .shadow(color: .black.opacity(0.06), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    BodySignalsCard()
}
