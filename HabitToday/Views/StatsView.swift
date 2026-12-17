//
//  StatsView.swift
//  HabitToday
//

import Foundation
import SwiftUI
import Charts

/// Progress over the last seven days, for all habits and for each one.
struct StatsView: View {
    @Environment(HabitStore.self) private var store

    var body: some View {
        NavigationStack {
            Group {
                if store.habits.isEmpty {
                    ContentUnavailableView("No Stats Yet", systemImage: "chart.bar",
                                           description: Text("Add a habit on the Today tab to see your progress here."))
                } else {
                    statsList
                }
            }
            .navigationTitle("Stats")
        }
    }

    private var statsList: some View {
        let today = Date.now
        let week = store.lastSevenDays(endingOn: today)
        let checkIns = week.reduce(0) { $0 + $1.done }

        return List {
            Section {
                Chart(week) { day in
                    BarMark(
                        x: .value("Day", day.date, unit: .day),
                        y: .value("Habits done", day.done)
                    )
                    .foregroundStyle(Color.accentColor.gradient)
                    .cornerRadius(4)
                }
                .chartYScale(domain: 0...max(store.totalCount, 1))
                .chartXAxis {
                    AxisMarks(values: .stride(by: .day)) { _ in
                        AxisValueLabel(format: .dateTime.weekday(.narrow), centered: true)
                    }
                }
                .frame(height: 180)
                .padding(.vertical, 8)
            } header: {
                Text("Last 7 Days")
            } footer: {
                Text("\(checkIns) of \(store.totalCount * 7) check-ins completed.")
            }

            Section("By Habit") {
                ForEach(store.habits) { habit in
                    let days = store.daysCompleted(habit, endingOn: today)
                    HStack(spacing: 14) {
                        HabitIcon(symbol: habit.symbol, tint: habit.tint.color)
                        VStack(alignment: .leading, spacing: 6) {
                            Text(habit.name)
                            ProgressView(value: Double(days), total: 7)
                                .tint(habit.tint.color)
                        }
                        Text("\(days)/7")
                            .font(.subheadline.monospacedDigit())
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 4)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("\(habit.name), done on \(days) of the last 7 days")
                }
            }
        }
        .listStyle(.insetGrouped)
    }
}

#Preview {
    StatsView()
        .environment(HabitStore(previewHabits: HabitStore.sample))
}
