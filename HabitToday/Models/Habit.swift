//
//  Habit.swift
//  HabitToday
//

import Foundation
import SwiftUI

/// The part of the day a habit belongs to. Used to group the Today list.
enum DayPeriod: String, CaseIterable, Identifiable, Codable {
    case morning = "Morning"
    case evening = "Evening"

    var id: Self { self }
}

/// The colors a habit icon can use. Stored by name so habits can be saved to disk.
enum HabitTint: String, CaseIterable, Identifiable, Codable {
    case teal, blue, indigo, purple, pink, orange, green

    var id: Self { self }

    var color: Color {
        switch self {
        case .teal: .teal
        case .blue: .blue
        case .indigo: .indigo
        case .purple: .purple
        case .pink: .pink
        case .orange: .orange
        case .green: .green
        }
    }

    var name: String { rawValue.capitalized }
}

/// A habit the person wants to keep, with the moments it was completed.
struct Habit: Identifiable, Hashable, Codable {
    var id = UUID()
    var name: String
    var detail: String
    var symbol: String
    var tint: HabitTint
    var period: DayPeriod
    var completions: [Date] = []

    /// When the habit was completed on the given day, if it was.
    func completion(on day: Date, calendar: Calendar = .current) -> Date? {
        completions.first { calendar.isDate($0, inSameDayAs: day) }
    }

    func isDone(on day: Date, calendar: Calendar = .current) -> Bool {
        completion(on: day, calendar: calendar) != nil
    }
}

/// How many habits were completed on one day. Used by the Stats chart.
struct DaySummary: Identifiable {
    let date: Date
    let done: Int

    var id: Date { date }
}
