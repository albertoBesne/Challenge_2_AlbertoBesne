//
//  ReminderStore.swift
//  RemindersApp
//
//  Created by Alberto Besne Cabrera on 14/11/25.
//


import Foundation
import Combine
internal import SwiftUI

class ReminderStore: ObservableObject {
    @Published var reminders: [Reminder] = []

    // MARK: - CRUD

    func addReminder(title: String, notes: String, dueDate: Date, flagged: Bool) {
        let newReminder = Reminder(
            title: title,
            notes: notes,
            dueDate: dueDate,
            isFlagged: flagged,
            isCompleted: false
        )
        reminders.append(newReminder)
    }

    func toggleCompleted(_ reminder: Reminder) {
        if let index = reminders.firstIndex(of: reminder) {
            reminders[index].isCompleted.toggle()
        }
    }

    func deleteReminder(_ reminder: Reminder) {
        reminders.removeAll { $0.id == reminder.id }
    }
}
