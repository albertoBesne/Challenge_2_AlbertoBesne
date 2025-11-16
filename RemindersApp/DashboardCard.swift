//
//  DashboardCard.swift
//  RemindersApp
//
//  Created by Alberto Besne Cabrera on 14/11/25.
//

import Foundation
internal import SwiftUI

struct DashboardCard: View {
    let title: String
    let count: Int
    let color: Color
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon)
                .font(.largeTitle)
                .foregroundColor(color)

            Text(title)
                .font(.headline)

            Text("\(count)")
                .font(.title.bold())
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 120)
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}
