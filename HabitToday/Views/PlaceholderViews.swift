//
//  PlaceholderViews.swift
//  HabitToday
//

import SwiftUI

/// Stats and Settings are placeholders in this first prototype.
struct StatsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView("Stats Coming Soon", systemImage: "chart.bar",
                                   description: Text("Your weekly progress will appear here."))
                .navigationTitle("Stats")
        }
    }
}

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView("Settings Coming Soon", systemImage: "gearshape",
                                   description: Text("Reminders and preferences will live here."))
                .navigationTitle("Settings")
        }
    }
}
