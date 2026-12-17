//
//  HabitStore.swift
//  HabitToday
//

import Foundation
import SwiftUI
import Observation

/// Holds the habits and saves them to a JSON file on the device.
@Observable
final class HabitStore {
    private(set) var habits: [Habit]

    @ObservationIgnored private let fileURL: URL?
    @ObservationIgnored private let calendar = Calendar.current

    /// Loads the saved habits, or the sample habits on first launch.
    init() {
        let url = URL.applicationSupportDirectory.appending(path: "habits.json")
        fileURL = url
        if let data = try? Data(contentsOf: url),
           let saved = try? JSONDecoder().decode([Habit].self, from: data) {
            habits = saved
        } else {
            habits = Self.sample
            save()
        }
    }

    /// A store that lives only in memory, for previews. Nothing is saved.
    init(previewHabits: [Habit]) {
        fileURL = nil
        habits = previewHabits
    }

    // MARK: - Today

    var totalCount: Int { habits.count }

    func doneCount(on day: Date) -> Int {
        habits.filter { $0.isDone(on: day, calendar: calendar) }.count
    }

    func habits(in period: DayPeriod) -> [Habit] {
        habits.filter { $0.period == period }
    }

    /// Marks the habit as done on the given day, or undoes it if it was already done.
    func toggle(_ habit: Habit, on day: Date) {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else { return }
        if habits[index].isDone(on: day, calendar: calendar) {
            habits[index].completions.removeAll { calendar.isDate($0, inSameDayAs: day) }
        } else {
            habits[index].completions.append(calendar.isDateInToday(day) ? .now : day)
        }
        save()
    }

    func add(_ habit: Habit) {
        habits.append(habit)
        save()
    }

    func delete(_ habit: Habit) {
        habits.removeAll { $0.id == habit.id }
        save()
    }

    func resetToSample() {
        habits = Self.sample
        save()
    }

    // MARK: - Stats

    /// Habits completed on each of the last seven days, oldest first.
    func lastSevenDays(endingOn day: Date) -> [DaySummary] {
        let end = calendar.startOfDay(for: day)
        return (0..<7).reversed().compactMap { offset in
            guard let date = calendar.date(byAdding: .day, value: -offset, to: end) else { return nil }
            return DaySummary(date: date, done: doneCount(on: date))
        }
    }

    /// On how many of the last seven days the habit was completed.
    func daysCompleted(_ habit: Habit, endingOn day: Date) -> Int {
        let end = calendar.startOfDay(for: day)
        return (0..<7).filter { offset in
            guard let date = calendar.date(byAdding: .day, value: -offset, to: end) else { return false }
            return habit.isDone(on: date, calendar: calendar)
        }.count
    }

    // MARK: - Saving

    private func save() {
        guard let fileURL else { return }
        do {
            try FileManager.default.createDirectory(at: fileURL.deletingLastPathComponent(),
                                                    withIntermediateDirectories: true)
            let data = try JSONEncoder().encode(habits)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            print("HabitToday could not save habits: \(error)")
        }
    }

    // MARK: - Sample data

    /// Four habits with some history from the past days, so Stats is not empty on first launch.
    static var sample: [Habit] {
        let calendar = Calendar.current
        func daysAgo(_ offset: Int, hour: Int) -> Date {
            let day = calendar.date(byAdding: .day, value: -offset, to: .now) ?? .now
            return calendar.date(bySettingHour: hour, minute: 15, second: 0, of: day) ?? day
        }
        return [
            Habit(name: "Drink water", detail: "8 glasses", symbol: "drop.fill",
                  tint: .blue, period: .morning,
                  completions: [1, 2, 3, 4, 6].map { daysAgo($0, hour: 8) }),
            Habit(name: "Stretch", detail: "10 minutes", symbol: "figure.flexibility",
                  tint: .orange, period: .morning,
                  completions: [1, 3, 5].map { daysAgo($0, hour: 7) }),
            Habit(name: "Read", detail: "20 pages", symbol: "book.fill",
                  tint: .indigo, period: .evening,
                  completions: [1, 2, 4, 5].map { daysAgo($0, hour: 21) }),
            Habit(name: "Meditate", detail: "10 minutes", symbol: "brain.head.profile",
                  tint: .purple, period: .evening,
                  completions: [2, 6].map { daysAgo($0, hour: 22) })
        ]
    }
}
