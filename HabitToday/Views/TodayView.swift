//
//  TodayView.swift
//  HabitToday
//

import SwiftUI

/// The Today screen: large title, add button in the navigation bar,
/// progress summary on top and habits grouped by time of day.
struct TodayView: View {
    @Environment(HabitStore.self) private var store
    @State private var isAddingHabit = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ProgressSummaryCard(done: store.doneCount, total: store.totalCount)
                }

                ForEach(DayPeriod.allCases) { period in
                    let habits = store.habits(in: period)
                    if !habits.isEmpty {
                        Section(period.rawValue) {
                            ForEach(habits) { habit in
                                HabitRow(habit: habit) {
                                    store.toggle(habit)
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
            .sensoryFeedback(.success, trigger: store.doneCount)
        }
    }
}

#Preview {
    TodayView()
        .environment(HabitStore())
}
