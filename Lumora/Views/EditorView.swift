//
//  EditorView.swift
//  Lumora
//

import SwiftUI

struct SessionWorkspaceView: View {
    @EnvironmentObject private var viewModel: LumoraViewModel

    var body: some View {
        VStack(spacing: 20) {
            WorkspaceToolbar()

            HStack(alignment: .top, spacing: 20) {
                VStack(spacing: 20) {
                    RecordingHeroView()
                    TranscriptPanel()
                }
                .frame(minWidth: 500)

                NotesPanel()
                    .frame(minWidth: 360, maxWidth: 470)
            }
            .frame(maxHeight: .infinity)

            RecordingControlsView()
        }
    }
}

struct WorkspaceToolbar: View {
    @EnvironmentObject private var viewModel: LumoraViewModel

    var body: some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text(viewModel.selectedSession.title)
                    .font(LumoraType.display)
                    .foregroundStyle(LumoraColor.ink)
                Text("Never lose important information again.")
                    .font(LumoraType.body)
                    .foregroundStyle(LumoraColor.muted)
            }

            Spacer()

            StatusIndicatorView(status: viewModel.status)

            Button {
                NSApp.sendAction(Selector(("showSettingsWindow:")), to: nil, from: nil)
            } label: {
                Image(systemName: "gearshape")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(LumoraColor.muted)
                    .padding(10)
                    .background(.white.opacity(0.34), in: Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Settings")
        }
        .padding(.horizontal, 4)
    }
}

struct RecordingControlsView: View {
    @EnvironmentObject private var viewModel: LumoraViewModel

    var body: some View {
        HStack(spacing: 14) {
            LumoraActionButton(
                title: "Start Recording",
                icon: "mic.fill",
                role: .primary,
                isDisabled: !viewModel.canStartRecording
            ) {
                Task { await viewModel.startRecording() }
            }
            .keyboardShortcut("r", modifiers: .command)

            LumoraActionButton(
                title: "Stop Recording",
                icon: "stop.fill",
                role: .danger,
                isDisabled: !viewModel.canStopRecording
            ) {
                Task { await viewModel.stopRecording() }
            }
            .keyboardShortcut(".", modifiers: .command)

            Spacer()

            LumoraActionButton(
                title: viewModel.status == .generating ? "Generating" : "Generate Notes",
                icon: "sparkles",
                role: .secondary,
                isDisabled: !viewModel.canGenerateNotes
            ) {
                Task { await viewModel.generateNotes() }
            }
            .keyboardShortcut("g", modifiers: .command)
        }
        .padding(16)
        .glassSurface(radius: LumoraRadius.xl, tint: .white.opacity(0.36), shadowOpacity: 0.10)
    }
}
