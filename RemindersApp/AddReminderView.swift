//
//  AddReminderView.swift
//  RemindersApp
//
//  Created by Alberto Besne Cabrera on 14/11/25.
//

import Foundation
internal import SwiftUI


struct AddReminderView: View {
    @EnvironmentObject var store: ReminderStore
    @Environment(\.dismiss) var dismiss

    @State private var title = ""
    @State private var notes = ""
    @State private var dueDate = Date()
    @State private var flagged = false

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Details")) {
                    TextField("Title", text: $title)
                    TextField("Notes", text: $notes)
                }

                DatePicker("Due Date", selection: $dueDate, displayedComponents: [.date, .hourAndMinute])

                Toggle("Flagged", isOn: $flagged)
            }
            .navigationTitle("New Reminder")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        store.addReminder(
                            title: title,
                            notes: notes,
                            dueDate: dueDate,
                            flagged: flagged
                        )
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
}
