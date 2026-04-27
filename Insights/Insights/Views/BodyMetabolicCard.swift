//
//  BodyMetabolicCard.swift
//  Insights
//
//  Created by Jeevitha S on 26/04/2026.
//

import SwiftUI
import Charts

struct BodyMetabolicCard: View {
    @StateObject private var vm = BodyMetabolicViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Body & Metabolic Trends")
                .font(.dmSans(.bold, size: 16))
                .foregroundStyle(AppColor.textPrimary)
                .padding(.horizontal, 2)

            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Your weight")
                            .font(.dmSans(.semibold, size: 16))
                            .foregroundStyle(AppColor.textPrimary)

                        Text("in kg")
                            .font(.dmSans(.regular, size: 11))
                            .foregroundStyle(AppColor.textSecondary)
                    }

                    Spacer()

                    HStack(spacing: 0) {
                        ForEach(BodyMetabolicViewModel.Mode.allCases, id: \.self) { m in
                            Text(m.rawValue)
                                .font(.dmSans(.semibold, size: 10))
                                .foregroundStyle(vm.mode == m ? .white : AppColor.textSecondary)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 7)
                                .background(vm.mode == m ? .black : .clear)
                                .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))
                                .onTapGesture { vm.mode = m }
                        }
                    }
                    .background(Color.white.opacity(0.55))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }

                BodyWeightLineChart(points: vm.points)
                    .frame(height: 170)
            }
            .padding(12)
            .background(AppColor.card)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }
}

struct BodyWeightLineChart: View {
    let points: [BodyMetabolicViewModel.WeightPoint]

    var body: some View {
        Chart(points) { p in
            AreaMark(
                x: .value("Month", p.month),
                y: .value("Weight", p.value)
            )
            .foregroundStyle(
                LinearGradient(
                    colors: [AppColor.pink.opacity(0.45), AppColor.pink.opacity(0.03)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )

            LineMark(
                x: .value("Month", p.month),
                y: .value("Weight", p.value)
            )
            .foregroundStyle(AppColor.pink.opacity(0.95))
            .lineStyle(StrokeStyle(lineWidth: 2))

            PointMark(
                x: .value("Month", p.month),
                y: .value("Weight", p.value)
            )
            .symbolSize(18)
            .foregroundStyle(.white)
            .annotation(position: .overlay) {
                Circle().stroke(AppColor.pink.opacity(0.9), lineWidth: 1.2).frame(width: 7, height: 7)
            }
        }
        .chartYScale(domain: 25...76)
        .chartXAxis {
            AxisMarks(values: ["Jan", "Feb", "Mar", "Apr", "May"]) { _ in
                AxisValueLabel()
                    .font(.dmSans(.medium, size: 10))
                    .foregroundStyle(AppColor.textSecondary)
            }
        }
        .chartYAxis {
            AxisMarks(position: .leading, values: [25, 50, 75]) { value in
                AxisGridLine(stroke: StrokeStyle(lineWidth: 1, dash: [2, 4]))
                    .foregroundStyle(AppColor.muted.opacity(0.65))
                AxisValueLabel {
                    if let v = value.as(Double.self) {
                        Text("\(Int(v))")
                            .font(.dmSans(.medium, size: 10))
                            .foregroundStyle(AppColor.textSecondary)
                    }
                }
            }
        }
    }
}

#Preview {
    BodyMetabolicCard()
}
