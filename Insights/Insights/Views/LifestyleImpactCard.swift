//
//  LifestyleImpactCard.swift
//  Insights
//
//  Created by Jeevitha S on 26/04/2026.
//

import SwiftUI

struct LifestyleImpactCard: View {
    @StateObject private var vm = LifestyleImpactViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Lifestyle Impact")
                .font(.dmSans(.bold, size: 16))
                .foregroundStyle(AppColor.textPrimary)
                .padding(.horizontal, 2)

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Correlation Strength")
                        .font(.dmSans(.semibold, size: 16))
                        .foregroundStyle(AppColor.textPrimary)
                    Spacer()
                    Text("4 months")
                        .font(.dmSans(.medium, size: 10))
                        .foregroundStyle(AppColor.textSecondary)
                    Image(systemName: "chevron.down")
                        .font(.dmSans(.bold, size: 9))
                        .foregroundStyle(AppColor.textSecondary)
                }

                VStack(spacing: 8) {
                    ForEach(Array(vm.rows.enumerated()), id: \.offset) { r, rowName in
                        HStack(spacing: 7) {
                            Text(rowName)
                                .font(.dmSans(.medium, size: 10))
                                .foregroundStyle(AppColor.textSecondary)
                                .frame(width: 54, alignment: .leading)

                            ForEach(0..<9, id: \.self) { c in
                                RoundedRectangle(cornerRadius: 4, style: .continuous)
                                    .fill(vm.color(for: vm.values[r][c]))
                                    .frame(width: 21, height: 17)
                            }
                        }
                    }
                }
            }
            .padding(12)
            .background(AppColor.card)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }
}
#Preview {
    LifestyleImpactCard()
}
