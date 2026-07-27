//
//  TranscriptPanel.swift
//  Lumora
//

import SwiftUI

struct TranscriptPanel: View {
    @EnvironmentObject private var viewModel: LumoraViewModel

    var body: some View {
        GlassPanel(tint: .white.opacity(0.42)) {
            VStack(alignment: .leading, spacing: 18) {
                panelHeader

                if viewModel.transcript.isEmpty {
                    EmptyStateView(
                        symbol: "quote.bubble",
                        title: "No transcript yet",
                        subtitle: "Start recording and Lumora will turn speech into a clean, timestamped stream."
                    )
                    .frame(maxHeight: .infinity)
                } else {
                    ScrollViewReader { proxy in
                        ScrollView {
                            LazyVStack(alignment: .leading, spacing: 14) {
                                ForEach(viewModel.transcript) { segment in
                                    TranscriptSegmentRow(segment: segment)
                                        .id(segment.id)
                                }
                            }
                            .padding(.trailing, 4)
                        }
                        .scrollIndicators(.hidden)
                        .onChange(of: viewModel.transcript.count) { _, _ in
                            if let last = viewModel.transcript.last?.id {
                                withAnimation(LumoraMotion.gentle) {
                                    proxy.scrollTo(last, anchor: .bottom)
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private var panelHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Live Transcript")
                    .font(LumoraType.title)
                    .foregroundStyle(LumoraColor.ink)
                Text("Timestamped and speaker-ready")
                    .font(LumoraType.metadata)
                    .foregroundStyle(LumoraColor.muted)
            }
            Spacer()
        }
    }
}

struct TranscriptSegmentRow: View {
    let segment: TranscriptSegment

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Text(format(segment.timestamp))
                .font(LumoraType.mono)
                .foregroundStyle(LumoraColor.muted)
                .frame(width: 52, alignment: .leading)

            VStack(alignment: .leading, spacing: 5) {
                if let speaker = segment.speaker {
                    Text(speaker)
                        .font(LumoraType.metadata)
                        .foregroundStyle(LumoraColor.accent)
                }
                Text(segment.text)
                    .font(LumoraType.bodyLarge)
                    .foregroundStyle(LumoraColor.ink)
                    .lineSpacing(5)
                    .textSelection(.enabled)
            }
        }
        .padding(14)
        .background(.white.opacity(0.24), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .transition(.opacity.combined(with: .move(edge: .bottom)))
    }

    private func format(_ time: TimeInterval) -> String {
        String(format: "%02d:%02d", Int(time) / 60, Int(time) % 60)
    }
}
