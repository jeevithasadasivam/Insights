//
//  NavigationView.swift
//  Insights
//
//  Created by Jeevitha S on 26/04/2026.
//

import SwiftUI

struct NavigationView: View {
    var body: some View {
        HStack {
            VStack() {
                HStack(spacing: 4) {
                    Circle().fill(AppColor.navFill1).frame(width: 12, height: 12)
                    Circle().fill(AppColor.navFill2).frame(width: 12, height: 12)
                }
                HStack(spacing: 4) {
                    Circle().fill(AppColor.navFill2).frame(width: 12, height: 12)
                    Circle().fill(AppColor.navFill1).frame(width: 12, height: 12)
                }
            }
            Spacer()

            Text("Insights")
                .font(.dmSans(.semibold, size: 16))
                .foregroundStyle(AppColor.textPrimary)

            Spacer()
            Color.clear.frame(width: 16)
        }
        .padding(6)
    }
}

#Preview {
    NavigationView()
}
