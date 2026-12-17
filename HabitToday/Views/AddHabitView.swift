//
//  AddHabitView.swift
//  HabitToday
//

import Foundation
import SwiftUI

/// A small form, presented as a sheet, to add a new habit.
struct AddHabitView: View {
    @Environment(HabitStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var detail = ""
    @State private var period: DayPeriod = .morning
    @State private var symbol = "star.fill"
    @State private var tint: HabitTint = .teal

    private struct IconOption: Identifiable {
        let symbol: String
        let label: String
        var id: String { symbol }
    }

    private let icons: [IconOption] = [
        IconOption(symbol: "star.fill", label: "Star"),
        IconOption(symbol: "drop.fill", label: "Water"),
        IconOption(symbol: "book.fill", label: "Book"),
        IconOption(symbol: "figure.walk", label: "Walk"),
        IconOption(symbol: "bed.double.fill", label: "Sleep"),
        IconOption(symbol: "leaf.fill", label: "Leaf"),
        IconOption(symbol: "heart.fill", label: "Heart"),
        IconOption(symbol: "brain.head.profile", label: "Mind")
    ]

    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack(spacing: 14) {
                        HabitIcon(symbol: symbol, tint: tint.color)
                        TextField("Name", text: $name)
                    }
                    TextField("Goal, for example 10 minutes", text: $detail)
                }

                Section("When") {
                    Picker("Time of day", selection: $period) {
                        ForEach(DayPeriod.allCases) { period in
                            Text(period.rawValue).tag(period)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Icon") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 44))], spacing: 12) {
                        ForEach(icons) { icon in
                            Button {
                                symbol = icon.symbol
                            } label: {
                                Image(systemName: icon.symbol)
                                    .font(.title3)
                                    .frame(width: 44, height: 44)
                                    .background(symbol == icon.symbol ? Color.accentColor.opacity(0.2) : Color.clear,
                                                in: .circle)
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(icon.label)
                            .accessibilityAddTraits(symbol == icon.symbol ? .isSelected : [])
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section("Color") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 44))], spacing: 12) {
                        ForEach(HabitTint.allCases) { option in
                            Button {
                                tint = option
                            } label: {
                                Circle()
                                    .fill(option.color.gradient)
                                    .frame(width: 30, height: 30)
                                    .overlay {
                                        if tint == option {
                                            Image(systemName: "checkmark")
                                                .font(.caption.weight(.bold))
                                                .foregroundStyle(.white)
                                        }
                                    }
                                    .frame(width: 44, height: 44)
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(option.name)
                            .accessibilityAddTraits(tint == option ? .isSelected : [])
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        store.add(Habit(name: trimmedName, detail: detail, symbol: symbol,
                                        tint: tint, period: period))
                        dismiss()
                    }
                    .disabled(trimmedName.isEmpty)
                }
            }
        }
    }
}

#Preview {
    AddHabitView()
        .environment(HabitStore(previewHabits: HabitStore.sample))
}
