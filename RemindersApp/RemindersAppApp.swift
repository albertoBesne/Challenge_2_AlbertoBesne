//
//  RemindersAppApp.swift
//  RemindersApp
//
//  Created by Alberto Besne Cabrera on 14/11/25.
//

internal import SwiftUI

@main
struct AcademyRemindersApp: App {
    @StateObject var store = ReminderStore()     // ← Crear una sola instancia global

    var body: some Scene {
        WindowGroup {
            SplashScreenView()
                .environmentObject(store)        // ← Inyectar en toda la app
        }
    }
}

