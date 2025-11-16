//
//  SplashScreenView.swift
//  RemindersApp
//
//  Created by Alberto Besne Cabrera on 16/11/25.
//

import Foundation
internal import SwiftUI

struct SplashScreenView: View {
    @State private var isActive = false

    var body: some View {
        if isActive {
            DashboardView()   // ← tu pantalla principal
        } else {
            ZStack {
                Color.white
                    .ignoresSafeArea()

                Image("AppIcon")  // ← nombre del archivo del logo en Assets
                    .resizable()
                    .scaledToFit()
                    .frame(width: 180, height: 180)
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    withAnimation {
                        isActive = true
                    }
                }
            }
        }
    }
}
