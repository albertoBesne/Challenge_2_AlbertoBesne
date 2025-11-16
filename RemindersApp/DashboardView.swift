//
//  DashboardView.swift
//  RemindersApp
//
//  Created by Alberto Besne Cabrera on 14/11/25.
//

import Foundation
internal import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var store: ReminderStore
    @State private var showingAddReminder = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // MARK: Header
                    Text("Academic Reminders")
                        .font(.largeTitle.weight(.bold))
                        .padding(.horizontal)
                    
                    // MARK: Cards grid (2 per row)
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        
                        NavigationLink(value: "today") {
                            DashboardCard(
                                title: "Today",
                                count: countToday(),
                                color: .blue,
                                icon: "calendar"
                            )
                        }
                        
                        NavigationLink(value: "scheduled") {
                            DashboardCard(
                                title: "Scheduled",
                                count: countScheduled(),
                                color: .red,
                                icon: "calendar.badge.clock"
                            )
                        }
                        
                        NavigationLink(value: "all") {
                            DashboardCard(
                                title: "All",
                                count: store.reminders.count,
                                color: .gray,
                                icon: "tray"
                            )
                        }
                        
                        NavigationLink(value: "flagged") {
                            DashboardCard(
                                title: "Flagged",
                                count: countFlagged(),
                                color: .orange,
                                icon: "flag"
                            )
                        }
                        
                        NavigationLink(value: "completed") {
                            DashboardCard(
                                title: "Completed",
                                count: countCompleted(),
                                color: .gray.opacity(0.8),
                                icon: "checkmark"
                            )
                        }
                    }
                    .padding(.horizontal)
                    
                    
                    // MARK: Lists Section
                    Text("My Lists")
                        .font(.title2.weight(.semibold))
                        .padding(.horizontal)
                        .padding(.top, 6)
                    
                    VStack(spacing: 10) {
                        
                        // Default reminders list
                        NavigationLink {
                            ReminderListView(
                                title: "Reminders",
                                filter: .all,
                                store: store
                            )
                        } label: {
                            ReminderListRow(
                                title: "Reminders",
                                color: .orange,
                                count: store.reminders.count
                            )
                        }
                        
                        // Projects list
                        NavigationLink {
                            ReminderListView(
                                title: "Projects",
                                filter: .projects,
                                store: store
                            )
                        } label: {
                            ReminderListRow(
                                title: "Projects ⚠️",
                                color: .purple,
                                count: store.reminders.filter { $0.title.contains("Project") }.count
                            )
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.top)
                .padding(.bottom, 100) // espacio para botón flotante
            }
            
            // MARK: Add reminder sheet
            .sheet(isPresented: $showingAddReminder) {
                AddReminderView(onSave: store)
                    .presentationDetents([.medium, .large])
            }

            // MARK: Floating Add Button
            .overlay(alignment: .bottomTrailing) {
                Button(action: { showingAddReminder = true }) {
                    Image(systemName: "plus")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 64, height: 64)
                        .background(Circle().fill(Color.blue))
                        .shadow(radius: 6)
                }
                .padding()
            }

            // MARK: Navigation destinations
            .navigationDestination(for: String.self) { value in
                switch value {
                case "today":
                    ReminderListView(title: "Today", filter: .today, store: store)
                case "scheduled":
                    ReminderListView(title: "Scheduled", filter: .scheduled, store: store)
                case "all":
                    ReminderListView(title: "All", filter: .all, store: store)
                case "flagged":
                    ReminderListView(title: "Flagged", filter: .flagged, store: store)
                case "completed":
                    ReminderListView(title: "Completed", filter: .completed, store: store)
                default:
                    ReminderListView(title: "Reminders", filter: .all, store: store)
                }
            }
        }
    }

    // MARK: - Helpers

    func countToday() -> Int {
        let today = Calendar.current.startOfDay(for: Date())
        return store.reminders.filter {
            Calendar.current.isDate($0.dueDate, inSameDayAs: today)
        }.count
    }

    func countScheduled() -> Int {
        store.reminders.filter { $0.dueDate > Date() }.count
    }

    func countFlagged() -> Int {
        store.reminders.filter { $0.isFlagged }.count
    }

    func countCompleted() -> Int {
        store.reminders.filter { $0.isCompleted }.count
    }
}
