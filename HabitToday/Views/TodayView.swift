//
//  TodayView.swift
//  HabitToday
//

import Foundation
import SwiftUI

/// The Today screen: large title, add button in the navigation bar,
/// progress summary on top and habits grouped by time of day.
struct TodayView: View {
    @Environment(HabitStore.self) private var store
    @Environment(\.scenePhase) private var scenePhase

    @State private var isAddingHabit = false
    @State private var today = Date.now

    var body: some View {
        NavigationStack {
            Group {
                if store.habits.isEmpty {
                    ContentUnavailableView {
                        Label("No Habits Yet", systemImage: "checkmark.circle")
                    } description: {
                        Text("Add a habit to start building your day.")
                    } actions: {
                        Button("Add Habit") { isAddingHabit = true }
                            .buttonStyle(.borderedProminent)
                    }
                } else {
                    habitList
                }
            }
            .navigationTitle("Today")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button("Add Habit", systemImage: "plus") {
                        isAddingHabit = true
                    }
                }
            }
            .sheet(isPresented: $isAddingHabit) {
                AddHabitView()
            }
            .sensoryFeedback(.success, trigger: store.doneCount(on: today))
            .onChange(of: scenePhase) { _, phase in
                // Moves Today to the new day if the app was left open overnight.
                if phase == .active { today = .now }
            }
        }
    }

    private var habitList: some View {
        List {
            Section {
                ProgressSummaryCard(day: today, done: store.doneCount(on: today), total: store.totalCount)
            }

            ForEach(DayPeriod.allCases) { period in
                let habits = store.habits(in: period)
                if !habits.isEmpty {
                    Section(period.rawValue) {
                        ForEach(habits) { habit in
                            HabitRow(habit: habit, day: today) {
                                store.toggle(habit, on: today)
                            }
                            .swipeActions {
                                Button("Delete", systemImage: "trash", role: .destructive) {
                                    store.delete(habit)
                                }
                            }
                        }
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}

#Preview {
    TodayView()
        .environment(HabitStore(previewHabits: HabitStore.sample))
}

#Preview("Empty") {
    TodayView()
        .environment(HabitStore(previewHabits: []))
}
