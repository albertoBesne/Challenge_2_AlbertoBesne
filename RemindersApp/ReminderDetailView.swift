//
//  ReminderDetailView.swift
//  RemindersApp
//
//  Created by Alberto Besne Cabrera on 14/11/25.
//

import Foundation
internal import SwiftUI

struct ReminderDetailView: View {
    @EnvironmentObject private var store: ReminderStore
    @Environment(\.dismiss) private var dismiss
    @State private var editable: Reminder
    @State private var isEditing = false
    
    init(reminder: Reminder) {
        _editable = State(initialValue: reminder)
    }
    
    var body: some View {
        Form {
            Section {
                TextField("Title", text: $editable.title)
                TextField("Details", text: $editable.details)
                DatePicker("Due Date", selection: $editable.dueDate, displayedComponents: [.date, .hourAndMinute])
                Toggle("Completed", isOn: $editable.isCompleted)
                Toggle("Flagged", isOn: $editable.isFlagged)
            }
        }
        .navigationTitle("Reminder")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    store.update(editable)
                    dismiss()
                }
            }
        }
    }
}

