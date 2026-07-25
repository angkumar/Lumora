//
//  LumoraApp.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//

import SwiftUI

@main
struct LumoraApp: App {
    @StateObject private var viewModel = LumoraViewModel()
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                // 1. The Living Background
                AnimatedBackground()
                
                // 2. The Floating UI
                HStack(spacing: 0) {
                    SidebarView()
                    EditorView()
                }
            }
            .environmentObject(viewModel)
            .ignoresSafeArea()
            .frame(minWidth: 1000, minHeight: 700)
        }
        // Hides standard macOS chrome for a seamless glass window
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentMinSize)
    }
}

// MARK: - Animated Background
struct AnimatedBackground: View {
    @State private var start = UnitPoint(x: 0, y: 0)
    @State private var end = UnitPoint(x: 1, y: 1)
    
    var body: some View {
        LinearGradient(
            colors: [
                DesignSystem.softCream,
                DesignSystem.babyBlue,
                DesignSystem.warmWhite,
                DesignSystem.softCyan
            ],
            startPoint: start,
            endPoint: end
        )
        .animation(.easeInOut(duration: 15).repeatForever(autoreverses: true), value: start)
        .onAppear {
            start = UnitPoint(x: 1, y: 0)
            end = UnitPoint(x: 0, y: 1)
        }
        // Add a subtle noise overlay to make it feel tangible
        .overlay(
            Color.white.opacity(0.1)
                .blendMode(.overlay)
        )
    }
}
