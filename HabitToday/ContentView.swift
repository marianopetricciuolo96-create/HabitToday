//
//  ContentView.swift
//  HabitToday
//
//  Created by Mariano Petricciuolo on 09/12/2026.
//

import SwiftUI

/// The app's root: a standard tab bar with Today, Stats and Settings.
struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Today", systemImage: "checkmark.circle") {
                TodayView()
            }
            Tab("Stats", systemImage: "chart.bar") {
                StatsView()
            }
            Tab("Settings", systemImage: "gearshape") {
                SettingsView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(HabitStore(previewHabits: HabitStore.sample))
}
