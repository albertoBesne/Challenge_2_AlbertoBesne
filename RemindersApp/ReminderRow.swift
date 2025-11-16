//
//  ReminderRow.swift
//  RemindersApp
//
//  Created by Alberto Besne Cabrera on 14/11/25.
//

import Foundation
internal import SwiftUI

struct ReminderRow: View {
    var reminder: Reminder
    @EnvironmentObject private var store: ReminderStore
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Button(action: { store.toggleCompletion(reminder) }) {
                Image(systemName: reminder.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundColor(reminder.isCompleted ? .green : .gray)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(reminder.title)
                    .font(.headline)
                    .strikethrough(reminder.isCompleted)
                Text(reminder.details)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text("Due: \(reminder.dueDate, style: .date)")
                    .font(.caption)
                    .foregroundColor(.blue)
            }
        }
        .padding(.vertical, 6)
    }
}
