//
//  ReminderScheduler.swift
//  HabitToday
//

import Foundation
import UserNotifications

/// Schedules one gentle local notification a day.
enum ReminderScheduler {
    static let identifier = "daily-habit-reminder"

    /// Asks for permission if needed. Returns true when notifications are allowed.
    static func requestPermission() async -> Bool {
        let center = UNUserNotificationCenter.current()
        let settings = await center.notificationSettings()
        switch settings.authorizationStatus {
        case .authorized, .provisional, .ephemeral:
            return true
        case .notDetermined:
            let granted = try? await center.requestAuthorization(options: [.alert, .sound])
            return granted ?? false
        default:
            return false
        }
    }

    /// Replaces any existing reminder with a new one at the given hour and minute.
    static func schedule(hour: Int, minute: Int) async {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: [identifier])

        let content = UNMutableNotificationContent()
        content.title = "Time for today's habits"
        content.body = "A small step is enough. Open HabitToday to check in."
        content.sound = .default

        let time = DateComponents(hour: hour, minute: minute)
        let trigger = UNCalendarNotificationTrigger(dateMatching: time, repeats: true)
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)
        do {
            try await center.add(request)
        } catch {
            print("HabitToday could not schedule the reminder: \(error)")
        }
    }

    static func cancel() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [identifier])
    }
}
