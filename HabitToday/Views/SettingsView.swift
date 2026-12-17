//
//  SettingsView.swift
//  HabitToday
//

import Foundation
import SwiftUI

/// A daily reminder, a reset option and information about the project.
struct SettingsView: View {
    @Environment(HabitStore.self) private var store

    @AppStorage("reminderEnabled") private var reminderEnabled = false
    @AppStorage("reminderMinutes") private var reminderMinutes = 20 * 60

    @State private var permissionDenied = false
    @State private var isConfirmingReset = false

    /// The reminder time as a Date, for the time picker. Saved as minutes after midnight.
    private var reminderTime: Binding<Date> {
        Binding {
            Calendar.current.date(bySettingHour: reminderMinutes / 60, minute: reminderMinutes % 60,
                                  second: 0, of: .now) ?? .now
        } set: { newValue in
            let parts = Calendar.current.dateComponents([.hour, .minute], from: newValue)
            reminderMinutes = (parts.hour ?? 20) * 60 + (parts.minute ?? 0)
        }
    }

    private var appVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Toggle("Daily Reminder", isOn: $reminderEnabled)
                    if reminderEnabled {
                        DatePicker("Time", selection: reminderTime, displayedComponents: .hourAndMinute)
                    }
                } header: {
                    Text("Reminder")
                } footer: {
                    if permissionDenied {
                        Text("Notifications are turned off for HabitToday. You can allow them in the Settings app.")
                    } else {
                        Text("One gentle reminder a day, at the time you choose.")
                    }
                }

                Section {
                    Button("Reset to Sample Habits", role: .destructive) {
                        isConfirmingReset = true
                    }
                } footer: {
                    Text("Replaces your habits and their history with the four sample habits.")
                }

                Section("About") {
                    LabeledContent("Version", value: appVersion)
                    Text("HabitToday started as a designer's experiment: can AI help design an iPhone app that truly follows Apple's Human Interface Guidelines?")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Settings")
            .onChange(of: reminderEnabled) { _, isOn in
                Task { await updateReminder(isOn: isOn) }
            }
            .onChange(of: reminderMinutes) { _, _ in
                guard reminderEnabled else { return }
                Task { await updateReminder(isOn: true) }
            }
            .confirmationDialog("Reset to sample habits?", isPresented: $isConfirmingReset,
                                titleVisibility: .visible) {
                Button("Reset", role: .destructive) {
                    store.resetToSample()
                }
            } message: {
                Text("Your habits and their history will be replaced.")
            }
        }
    }

    private func updateReminder(isOn: Bool) async {
        guard isOn else {
            ReminderScheduler.cancel()
            return
        }
        if await ReminderScheduler.requestPermission() {
            permissionDenied = false
            await ReminderScheduler.schedule(hour: reminderMinutes / 60, minute: reminderMinutes % 60)
        } else {
            permissionDenied = true
            reminderEnabled = false
        }
    }
}

#Preview {
    SettingsView()
        .environment(HabitStore(previewHabits: HabitStore.sample))
}
