//
//  LumoraRootView.swift
//  Lumora
//

import SwiftUI

struct LumoraRootView: View {
    @EnvironmentObject private var viewModel: LumoraViewModel
    @State private var didAppear = false

    var body: some View {
        ZStack {
            LivingBackgroundView()

            HStack(spacing: viewModel.isSidebarCollapsed ? 14 : 24) {
                SidebarView()
                SessionWorkspaceView()
            }
            .padding(24)
            .opacity(didAppear ? 1 : 0)
            .offset(y: didAppear ? 0 : 14)
            .animation(LumoraMotion.appear, value: didAppear)
        }
        .ignoresSafeArea()
        .task { didAppear = true }
    }
}

struct LivingBackgroundView: View {
    @State private var drift = false

    var body: some View {
        ZStack {
            LumoraColor.creamWhite

            LinearGradient(
                colors: [
                    LumoraColor.cream.opacity(0.94),
                    .white.opacity(0.50),
                    LumoraColor.softBlue.opacity(0.24)
                ],
                startPoint: drift ? .topTrailing : .topLeading,
                endPoint: drift ? .bottomLeading : .bottomTrailing
            )

            Rectangle()
                .fill(.white.opacity(0.16))
                .background(.ultraThinMaterial.opacity(0.42))
        }
        .animation(.easeInOut(duration: 14).repeatForever(autoreverses: true), value: drift)
        .onAppear { drift = true }
    }
}
