//
//  ReminderModel.swift
//  RemindersApp
//
//  Created by Alberto Besne Cabrera on 14/11/25.
//

import Foundation
internal import SwiftUI

struct Reminder: Identifiable, Codable, Equatable {
    var id = UUID()
    var title: String
    var notes: String
    var dueDate: Date
    var isFlagged: Bool
    var isCompleted: Bool
}

