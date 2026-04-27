//
//  CycleTrendsCard.swift
//  Insights
//
//  Created by Jeevitha S on 26/04/2026.
//

import SwiftUI
import Combine


struct CycleTrendsCard: View {
    @StateObject private var vm = CycleTrendsViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Cycle Trends")
                .font(.dmSans(.bold, size: 16))
                .foregroundStyle(AppColor.textPrimary)
                .padding(.horizontal, 2)

            VStack {
                HStack {
                    Image(systemName: "chevron.left.circle")
                        .foregroundStyle(AppColor.textSecondary.opacity(0.65))
                    Spacer()
                    CycleBars(vm: vm)
                    Spacer()
                    Image(systemName: "chevron.right.circle")
                        .foregroundStyle(AppColor.textSecondary.opacity(0.65))
                }
            }
            .padding(12)
            .background(AppColor.card)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }
}

struct CycleBars: View {
    @ObservedObject var vm: CycleTrendsViewModel

    var body: some View {
        HStack(spacing: 30) {
            ForEach(Array(vm.days.enumerated()), id: \.offset) { idx, day in
                VStack(spacing: 20) {
                    Text("\(day)")
                        .font(.dmSans(.semibold, size: 11))
                        .foregroundStyle(AppColor.textPrimary)

                    ZStack {
                        Capsule().fill(AppColor.lavender1).frame(width: 14, height: 150)
                        Capsule().fill(AppColor.green.opacity(0.85)).frame(width: 14, height: 35).offset(y: -14)
                        Capsule().fill(AppColor.coral).frame(width: 14, height: 35).offset(y: 42)

                        Circle().fill(Color.white).frame(width: 6, height: 6).offset(y: -15)
                        Circle().fill(AppColor.pink).frame(width: 6, height: 6).offset(y: 48)
                    }

                    Text(vm.months[idx])
                        .font(.dmSans(.medium, size: 10))
                        .foregroundStyle(AppColor.textSecondary)
                }
            }
        }
    }
}

#Preview {
    CycleTrendsCard()
}
