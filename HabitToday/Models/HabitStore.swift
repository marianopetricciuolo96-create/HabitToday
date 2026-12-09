//
//  HabitStore.swift
//  HabitToday
//

import Foundation
import SwiftUI
import Observation

/// Holds today's habits in memory. Data is not saved yet: this is the first prototype.
@Observable
final class HabitStore {
    var habits: [Habit]

    init() {
        habits = Self.sample
    }

    var doneCount: Int { habits.filter(\.isDone).count }
    var totalCount: Int { habits.count }

    func habits(in period: DayPeriod) -> [Habit] {
        habits.filter { $0.period == period }
    }

    func toggle(_ habit: Habit) {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else { return }
        habits[index].completedAt = habits[index].isDone ? nil : .now
    }

    func add(_ habit: Habit) {
        habits.append(habit)
    }

    func delete(_ habit: Habit) {
        habits.removeAll { $0.id == habit.id }
    }

    static let sample: [Habit] = [
        Habit(name: "Drink water", detail: "8 glasses", symbol: "drop.fill",
              tint: .blue, period: .morning, completedAt: .now.addingTimeInterval(-3 * 3600)),
        Habit(name: "Stretch", detail: "10 minutes", symbol: "figure.flexibility",
              tint: .orange, period: .morning, completedAt: .now.addingTimeInterval(-2 * 3600)),
        Habit(name: "Read", detail: "20 pages", symbol: "book.fill",
              tint: .indigo, period: .evening),
        Habit(name: "Meditate", detail: "10 minutes", symbol: "brain.head.profile",
              tint: .purple, period: .evening)
    ]
}
