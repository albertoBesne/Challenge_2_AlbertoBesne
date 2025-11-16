//
//  ReminderListView.swift
//  RemindersApp
//
//  Created by Alberto Besne Cabrera on 14/11/25.
//

import Foundation
internal import SwiftUI

enum ReminderFilter {
    case all, today, scheduled, flagged, completed, projects
}

struct ReminderListView: View {
    @EnvironmentObject var store: ReminderStore
    
    let title: String
    let filter: ReminderFilter

    var filteredReminders: [Reminder] {
        switch filter {

        case .all:
            return store.reminders

        case .today:
            let today = Calendar.current.startOfDay(for: Date())
            return store.reminders.filter {
                Calendar.current.isDate($0.dueDate, inSameDayAs: today)
            }

        case .scheduled:
            return store.reminders.filter { $0.dueDate > Date() }

        case .flagged:
            return store.reminders.filter { $0.isFlagged }

        case .completed:
            return store.reminders.filter { $0.isCompleted }

        case .projects:
            return store.reminders.filter { $0.title.localizedCaseInsensitiveContains("project") }
        }
    }

    var body: some View {
        List {
            ForEach(filteredReminders) { reminder in
                HStack {
                    Button(action: {
                        store.toggleCompleted(reminder)
                    }) {
                        Image(systemName: reminder.isCompleted ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(reminder.isCompleted ? .green : .gray)
                    }

                    VStack(alignment: .leading) {
                        Text(reminder.title)
                            .font(.headline)
                        Text(reminder.notes)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }

                    Spacer()

                    if reminder.isFlagged {
                        Image(systemName: "flag.fill")
                            .foregroundColor(.orange)
                    }
                }
            }
            .onDelete { indexSet in
                indexSet.map { filteredReminders[$0] }.forEach(store.deleteReminder)
            }
        }
        .navigationTitle(title)
    }
}
