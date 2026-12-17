//
//  HabitRow.swift
//  HabitToday
//

import Foundation
import SwiftUI

/// One habit in the Today list. The whole row is a real button,
/// so VoiceOver reads it as one control with a clear state.
struct HabitRow: View {
    let habit: Habit
    let day: Date
    let onToggle: () -> Void

    private var completedAt: Date? { habit.completion(on: day) }
    private var isDone: Bool { completedAt != nil }

    private var subtitle: String {
        if let completedAt {
            return "Done at \(completedAt.formatted(date: .omitted, time: .shortened))"
        }
        return habit.detail
    }

    var body: some View {
        Button(action: onToggle) {
            HStack(spacing: 14) {
                HabitIcon(symbol: habit.symbol, tint: habit.tint.color)

                VStack(alignment: .leading, spacing: 2) {
                    Text(habit.name)
                        .foregroundStyle(.primary)
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer(minLength: 8)

                Image(systemName: isDone ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(isDone ? Color.accentColor : Color.secondary)
                    .contentTransition(.symbolEffect(.replace))
                    .accessibilityHidden(true)
            }
            .frame(minHeight: 44)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(habit.name)
        .accessibilityValue(isDone ? "Done" : "Not done")
        .accessibilityHint(isDone ? "Marks this habit as not done." : "Marks this habit as done.")
    }
}

#Preview {
    List {
        HabitRow(habit: HabitStore.sample[0], day: .now) {}
        HabitRow(habit: HabitStore.sample[2], day: .now) {}
    }
    .listStyle(.insetGrouped)
}
