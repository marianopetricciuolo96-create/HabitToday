//
//  ProgressSummaryCard.swift
//  HabitToday
//

import Foundation
import SwiftUI

/// The calm, encouraging summary at the top of the Today screen.
struct ProgressSummaryCard: View {
    let day: Date
    let done: Int
    let total: Int

    @ScaledMetric(relativeTo: .title) private var ringSize: CGFloat = 64
    @ScaledMetric(relativeTo: .title) private var ringWidth: CGFloat = 8

    private var progress: Double {
        total == 0 ? 0 : Double(done) / Double(total)
    }

    private var message: String {
        if total == 0 { return "Add your first habit to get started." }
        if done == 0 { return "A fresh start. One small step is enough." }
        if done == total { return "All done. Enjoy the rest of your day." }
        if total - done == 1 { return "Almost there, just one left." }
        return "Nice rhythm. \(total - done) to go, no rush."
    }

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .stroke(Color.accentColor.opacity(0.2), lineWidth: ringWidth)
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(Color.accentColor, style: StrokeStyle(lineWidth: ringWidth, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .animation(.smooth, value: progress)
                Text("\(done)/\(total)")
                    .font(.system(.title3, design: .rounded, weight: .bold))
                    .monospacedDigit()
            }
            .frame(width: ringSize, height: ringSize)

            VStack(alignment: .leading, spacing: 4) {
                Text(day, format: .dateTime.weekday(.wide).month(.wide).day())
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text(message)
                    .font(.system(.headline, design: .rounded))
            }
        }
        .padding(.vertical, 8)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(done) of \(total) habits done. \(message)")
    }
}

#Preview {
    List {
        ProgressSummaryCard(day: .now, done: 2, total: 4)
    }
    .listStyle(.insetGrouped)
}
