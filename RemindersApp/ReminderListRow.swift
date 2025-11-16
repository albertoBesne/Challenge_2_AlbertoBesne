//
//  ReminderListRow.swift
//  RemindersApp
//
//  Created by Alberto Besne Cabrera on 14/11/25.
//

import Foundation
internal import SwiftUI

struct ReminderListRow: View {
    var title: String
    var color: Color
    var count: Int
    
    var body: some View {
        HStack {
            Circle()
                .fill(color)
                .frame(width: 36, height: 36)
                .overlay(Image(systemName: "list.bullet").foregroundColor(.white))
            
            Text(title)
                .font(.headline)
            
            Spacer()
            
            Text("\(count)")
                .foregroundColor(.secondary)
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }
}
