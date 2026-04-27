//
//  StabilitySummaryCard.swift
//  Insights
//
//  Created by Jeevitha S on 26/04/2026.
//

import SwiftUI
import Combine
import Charts

// MARK: - Stability Summary (pixel-matched to design)
struct StabilitySummaryCard: View {
    @StateObject private var vm = StabilitySummaryViewModel()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Stability Summary")
                .font(.dmSans(.bold, size: 16))
                .foregroundStyle(AppColor.textPrimary)
                .padding(.horizontal, 2)
            
            VStack(alignment: .leading, spacing: 10) {
                Text("Based on your recent logs and symptom\npatterns.")
                    .font(.dmSans(.regular, size: 12))
                    .foregroundStyle(AppColor.textSecondary)
                    .lineSpacing(3)
                
                VStack(alignment: .leading, spacing: 0) {
                    Text("Stability Score")
                        .font(.dmSans(.semibold, size: 16))
                        .foregroundStyle(AppColor.textPrimary)
                    
                    Text("\(vm.score)%")
                        .font(.dmSans(.bold, size: 18))
                        .foregroundStyle(AppColor.textPrimary)
                }
                
                StabilityAreaChartView()
                    .frame(height: 185)
            }
            .padding(14)
            .background(AppColor.card)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }
}

// Downward triangle for tooltip pointer
struct TooltipTriangle: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        p.closeSubpath()
        return p
    }
}

struct StabilityAreaChartView: View {
    
    // Two-boundary data: upper = outer band top, lower = inner band top
    private let data: [StabilityPoint] = [
        StabilityPoint(month: "Jan", middle: 24.2, upper: 24.25, lower: 24.1),
        StabilityPoint(month: "Feb", middle: 25.6, upper: 26.6,  lower: 24.6),
        StabilityPoint(month: "Mar", middle: 28.0, upper: 29.5,  lower: 25.5),
        StabilityPoint(month: "Apr", middle: 30.6, upper: 32.8,  lower: 26.9)
    ]
    
    private let base: Double = 24.0
    private let dotY: Double = 27.0
    
    var body: some View {
        Chart {
            ForEach(data) { p in
                AreaMark(
                    x: .value("Month", p.month),
                    yStart: .value("Base", base),
                    yEnd: .value("Lower", p.upper),
                    series: .value("Band", "dark")
                )
                .interpolationMethod(.catmullRom)
                .foregroundStyle(Color(hex: "#7B6EC2"))   // solid, no .opacity()
            }
            
            ForEach(data) { p in
                AreaMark(
                    x: .value("Month", p.month),
                    yStart: .value("Lower", p.lower),
                    yEnd: .value("Middle", p.middle),
                    series: .value("Band", "light")
                )
                .interpolationMethod(.catmullRom)
                .foregroundStyle(Color(hex: "#C8C0EC").opacity(0.8))
            }
            
            // Dashed vertical at Mar
            RuleMark(x: .value("Current", "Mar"))
                .lineStyle(StrokeStyle(lineWidth: 1.2, dash: [5, 5]))
                .foregroundStyle(Color(hex: "#8A8F97").opacity(0.55))
                .annotation(position: .top, alignment: .center, spacing: 0) {
                    VStack(spacing: 0) {
                        // Tooltip bubble — fixedSize prevents truncation
                        Text("Stability\nImproving")
                            .multilineTextAlignment(.center)
                            .font(.dmSans(.semibold, size: 14))
                            .foregroundColor(.white)
                            .padding(.horizontal, 11)
                            .padding(.vertical, 8)
                            .fixedSize()
                            .background(Color(hex: "#1C1F26").opacity(0.88))
                            .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
                        
                        // Custom triangle pointer
                        TooltipTriangle()
                            .fill(Color(hex: "#1C1F26").opacity(0.88))
                            .frame(width: 10, height: 6)
                            .offset(y: -1)
                    }
                }
            
            //Teal dot at Mar on inner band boundary
            PointMark(
                x: .value("Month", "Mar"),
                y: .value("Value", dotY)
            )
            .symbolSize(70)
            .foregroundStyle(Color(hex: "#5E8E80"))
        }
        .chartYScale(domain: 24.0...35.0)
        .chartPlotStyle { $0.background(Color.clear) }
        .chartYAxis {
            AxisMarks(position: .leading, values: [24.0, 28.0, 32.0]) { value in
                AxisGridLine(stroke: StrokeStyle(lineWidth: 0.7, dash: [3, 6]))
                    .foregroundStyle(Color(hex: "#CDD3D6").opacity(0.55))
                AxisTick(length: 0)
                AxisValueLabel {
                    if let v = value.as(Double.self) {
                        Text("\(Int(v))d")
                            .font(.dmSans(.medium, size: 10))
                            .foregroundColor(Color(hex: "#8A8F97"))
                    }
                }
            }
        }
        .chartXAxis {
            AxisMarks(values: ["Jan", "Feb", "Mar", "Apr"]) { value in
                AxisTick(length: 0)
                
                AxisValueLabel {
                    if let m = value.as(String.self) {
                        Text(m)
                            .font(.dmSans(m == "Mar" ? .bold : .medium, size: 10))//
                            .foregroundColor(
                                m == "Mar"
                                ? Color(hex: "#22252B")
                                : Color(hex: "#8A8F97")
                            )
                    }
                }
            }
        }
    }
}

#Preview {
    StabilitySummaryCard()
}

