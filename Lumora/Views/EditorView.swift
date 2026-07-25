//
//  EditorView.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//

import SwiftUI

struct EditorView: View {
    @EnvironmentObject var viewModel: LumoraViewModel
    
    var body: some View {
        VStack(spacing: 24) {
            // Floating Top Toolbar
            TopToolbar()
            
            // Split Content Area
            HStack(spacing: 24) {
                // Transcript Panel
                VStack(alignment: .leading, spacing: 16) {
                    Text("Live Transcript")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(DesignSystem.textMuted)
                    
                    TextEditor(text: $viewModel.liveTranscript)
                        .font(.system(size: 18, weight: .regular, design: .default))
                        .foregroundColor(DesignSystem.textDark)
                        .scrollContentBackground(.hidden)
                        .lineSpacing(8)
                }
                .padding(32)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .liquidGlass(radius: DesignSystem.cornerRadiusLarge)
                
                // AI Notes Panel
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Text("AI Synthesis")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(DesignSystem.textMuted)
                        Spacer()
                        if viewModel.state == .generating {
                            ProgressView()
                                .scaleEffect(0.8)
                        }
                    }
                    
                    TextEditor(text: $viewModel.aiNotes)
                        .font(.system(size: 16, weight: .medium, design: .monospaced))
                        .foregroundColor(DesignSystem.textDark)
                        .scrollContentBackground(.hidden)
                        .lineSpacing(6)
                }
                .padding(32)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .liquidGlass(radius: DesignSystem.cornerRadiusLarge, opacity: 0.7)
            }
            
            // Floating Bottom Controls
            BottomControls()
        }
        .padding(.vertical, 24)
        .padding(.trailing, 24)
    }
}

struct TopToolbar: View {
    var body: some View {
        HStack {
            Text("October 12 — Design Sync")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundColor(DesignSystem.textDark)
            
            Spacer()
            
            HStack(spacing: 16) {
                Image(systemName: "magnifyingglass")
                Image(systemName: "square.and.arrow.up")
            }
            .font(.system(size: 18, weight: .semibold))
            .foregroundColor(DesignSystem.textMuted)
        }
        .padding(.horizontal, 8)
    }
}

struct BottomControls: View {
    @EnvironmentObject var viewModel: LumoraViewModel
    
    var body: some View {
        HStack(spacing: 20) {
            if viewModel.state == .recording {
                HStack(spacing: 16) {
                    Circle()
                        .fill(DesignSystem.accentRecord)
                        .frame(width: 10, height: 10)
                        .modifier(PulseEffect())
                    
                    Text(viewModel.formatTime(viewModel.elapsedTime))
                        .font(.system(size: 16, weight: .semibold, design: .monospaced))
                        .foregroundColor(DesignSystem.accentRecord)
                    
                    WaveformView(isRecording: true)
                }
                .padding(.horizontal, 16)
                .transition(.move(edge: .leading).combined(with: .opacity))
            }
            
            Spacer()
            
            GlassButton(
                title: viewModel.state == .recording ? "Stop Recording" : "Start Recording",
                icon: viewModel.state == .recording ? "stop.fill" : "mic.fill",
                isPrimary: viewModel.state == .recording,
                color: viewModel.state == .recording ? DesignSystem.accentRecord : DesignSystem.textDark
            ) {
                viewModel.toggleRecording()
            }
            
            GlassButton(
                title: "Generate Notes",
                icon: "sparkles",
                isPrimary: true,
                color: DesignSystem.textDark
            ) {
                // Manually trigger if needed
            }
            .opacity(viewModel.state == .idle && !viewModel.liveTranscript.isEmpty ? 1 : 0.5)
        }
        .padding(20)
        .liquidGlass(radius: DesignSystem.cornerRadiusLarge)
    }
}

struct PulseEffect: ViewModifier {
    @State private var isPulsing = false
    func body(content: Content) -> some View {
        content
            .scaleEffect(isPulsing ? 1.5 : 1.0)
            .opacity(isPulsing ? 0.3 : 1.0)
            .animation(Animation.easeInOut(duration: 1).repeatForever(autoreverses: true), value: isPulsing)
            .onAppear { isPulsing = true }
    }
}
