//
//  RecordingHeroView.swift
//  Lumora
//

import SwiftUI

struct RecordingHeroView: View {
    @EnvironmentObject private var viewModel: LumoraViewModel

    var body: some View {
        GlassPanel(tint: .white.opacity(0.32)) {
            HStack(spacing: 24) {
                micSurface

                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 10) {
                        Text(heroTitle)
                            .font(LumoraType.title)
                            .foregroundStyle(LumoraColor.ink)
                        if viewModel.status == .listening {
                            WaveformView(isActive: true)
                        }
                    }

                    Text(heroSubtitle)
                        .font(LumoraType.body)
                        .foregroundStyle(LumoraColor.muted)
                        .lineSpacing(4)

                    HStack(spacing: 16) {
                        metric(title: "Timer", value: viewModel.formattedTime(viewModel.elapsedTime))
                        metric(title: "Words", value: "\(viewModel.selectedSession.wordCount)")
                        metric(title: "Segments", value: "\(viewModel.transcript.count)")
                    }
                    .padding(.top, 6)
                }

                Spacer()
            }
        }
    }

    private var micSurface: some View {
        ZStack {
            Circle()
                .fill(viewModel.status == .listening ? LumoraColor.coral.opacity(0.15) : LumoraColor.accent.opacity(0.16))
                .frame(width: 104, height: 104)
            Circle()
                .strokeBorder(.white.opacity(0.66), lineWidth: 1)
                .frame(width: 104, height: 104)
            Image(systemName: viewModel.status == .listening ? "mic.fill" : "mic")
                .font(.system(size: 34, weight: .semibold))
                .foregroundStyle(viewModel.status == .listening ? LumoraColor.coral : LumoraColor.ink)
        }
        .modifier(RecordingPulseModifier(isActive: viewModel.status == .listening))
        .accessibilityLabel(viewModel.status == .listening ? "Recording active" : "Recording ready")
    }

    private var heroTitle: String {
        switch viewModel.status {
        case .ready: "Welcome to Lumora"
        case .listening: "Recording live"
        case .generating: "Structuring your notes"
        case .finished: "Session captured"
        }
    }

    private var heroSubtitle: String {
        switch viewModel.status {
        case .ready: "Turn lectures and meetings into organized AI-powered study notes."
        case .listening: "Lumora is listening, segmenting ideas, and preparing your transcript."
        case .generating: "Finding the argument, key concepts, and review questions."
        case .finished: "Review the transcript or generate a study-ready synthesis."
        }
    }

    private func metric(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value)
                .font(LumoraType.mono)
                .foregroundStyle(LumoraColor.ink)
            Text(title)
                .font(LumoraType.metadata)
                .foregroundStyle(LumoraColor.muted)
        }
        .accessibilityElement(children: .combine)
    }
}

struct RecordingPulseModifier: ViewModifier {
    let isActive: Bool
    @State private var pulse = false

    func body(content: Content) -> some View {
        content
            .scaleEffect(isActive && pulse ? 1.03 : 1)
            .shadow(color: LumoraColor.coral.opacity(isActive ? 0.24 : 0), radius: pulse ? 28 : 10)
            .animation(isActive ? .easeInOut(duration: 1.1).repeatForever(autoreverses: true) : .default, value: pulse)
            .onAppear { pulse = true }
    }
}
