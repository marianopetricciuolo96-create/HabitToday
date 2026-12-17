//
//  HabitIcon.swift
//  HabitToday
//

import SwiftUI

/// The rounded, colored SF Symbol shown next to a habit. Scales with Dynamic Type.
struct HabitIcon: View {
    let symbol: String
    let tint: Color

    @ScaledMetric(relativeTo: .body) private var size: CGFloat = 30

    var body: some View {
        Image(systemName: symbol)
            .font(.body.weight(.semibold))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(tint.gradient, in: .rect(cornerRadius: 8))
            .accessibilityHidden(true)
    }
}

#Preview {
    HabitIcon(symbol: "drop.fill", tint: .blue)
}
