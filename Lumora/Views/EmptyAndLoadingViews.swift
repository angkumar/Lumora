//
//  EmptyAndLoadingViews.swift
//  Lumora
//

import SwiftUI

struct EmptyStateView: View {
    let symbol: String
    let title: String
    let subtitle: String

    var body: some View {
        VStack(spacing: 14) {
            Image(systemName: symbol)
                .font(.system(size: 28, weight: .semibold))
                .foregroundStyle(LumoraColor.accent)
                .frame(width: 66, height: 66)
                .background(.white.opacity(0.34), in: Circle())

            VStack(spacing: 6) {
                Text(title)
                    .font(LumoraType.section)
                    .foregroundStyle(LumoraColor.ink)
                Text(subtitle)
                    .font(LumoraType.body)
                    .foregroundStyle(LumoraColor.muted)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .frame(maxWidth: 320)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(28)
        .accessibilityElement(children: .combine)
    }
}

struct GeneratingNotesView: View {
    @State private var phase = false

    var body: some View {
        VStack(spacing: 18) {
            ZStack {
                Circle()
                    .stroke(LumoraColor.accent.opacity(0.18), lineWidth: 10)
                    .frame(width: 74, height: 74)
                Circle()
                    .trim(from: 0, to: 0.72)
                    .stroke(LumoraColor.accent, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                    .frame(width: 74, height: 74)
                    .rotationEffect(.degrees(phase ? 360 : 0))
            }
            .animation(.linear(duration: 1.2).repeatForever(autoreverses: false), value: phase)

            VStack(spacing: 6) {
                Text("Reading the transcript")
                    .font(LumoraType.section)
                    .foregroundStyle(LumoraColor.ink)
                Text("Finding the argument, concepts, and useful review prompts.")
                    .font(LumoraType.body)
                    .foregroundStyle(LumoraColor.muted)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear { phase = true }
        .accessibilityLabel("Generating AI notes")
    }
}
