//
//  Habit.swift
//  HabitToday
//

import Foundation
import SwiftUI

/// The part of the day a habit belongs to. Used to group the Today list.
enum DayPeriod: String, CaseIterable, Identifiable {
    case morning = "Morning"
    case evening = "Evening"

    var id: Self { self }
}

/// A single habit the person wants to keep.
struct Habit: Identifiable, Hashable {
    let id = UUID()
    var name: String
    var detail: String
    var symbol: String
    var tint: Color
    var period: DayPeriod
    var completedAt: Date?

    var isDone: Bool { completedAt != nil }
}
