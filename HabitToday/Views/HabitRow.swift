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
    let onToggle: () -> Void

    @ScaledMetric(relativeTo: .body) private var iconSize: CGFloat = 30

    private var subtitle: String {
        if let completedAt = habit.completedAt {
            return "Done at \(completedAt.formatted(date: .omitted, time: .shortened))"
        }
        return habit.detail
    }

    var body: some View {
        Button(action: onToggle) {
            HStack(spacing: 14) {
                Image(systemName: habit.symbol)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(width: iconSize, height: iconSize)
                    .background(habit.tint.gradient, in: .rect(cornerRadius: 8))
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 2) {
                    Text(habit.name)
                        .foregroundStyle(.primary)
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Spacer(minLength: 8)

                Image(systemName: habit.isDone ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(habit.isDone ? Color.accentColor : Color.secondary)
                    .contentTransition(.symbolEffect(.replace))
                    .accessibilityHidden(true)
            }
            .frame(minHeight: 44)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(habit.name)
        .accessibilityValue(habit.isDone ? "Done" : "Not done")
        .accessibilityHint(habit.isDone ? "Marks this habit as not done." : "Marks this habit as done.")
    }
}

#Preview {
    List {
        HabitRow(habit: HabitStore.sample[0]) {}
        HabitRow(habit: HabitStore.sample[2]) {}
    }
    .listStyle(.insetGrouped)
}
