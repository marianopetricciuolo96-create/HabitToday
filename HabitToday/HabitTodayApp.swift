//
//  HabitTodayApp.swift
//  HabitToday
//
//  Created by Mariano Petricciuolo on 09/12/2026.
//

import SwiftUI

@main
struct HabitTodayApp: App {
    @State private var store = HabitStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
        }
    }
}
