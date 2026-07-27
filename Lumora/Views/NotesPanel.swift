//
//  NotesPanel.swift
//  Lumora
//

import SwiftUI

struct NotesPanel: View {
    @EnvironmentObject private var viewModel: LumoraViewModel

    var body: some View {
        GlassPanel(tint: .white.opacity(0.50)) {
            VStack(alignment: .leading, spacing: 18) {
                header

                if viewModel.status == .generating {
                    GeneratingNotesView()
                        .frame(maxHeight: .infinity)
                } else if let notes = viewModel.notes {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 16) {
                            SummaryBlock(summary: notes.summary)
                            ConceptGrid(concepts: notes.keyConcepts)
                            ForEach(notes.sections) { section in
                                AISectionCard(section: section)
                            }
                            ReviewQuestionsView(questions: notes.reviewQuestions)
                        }
                        .padding(.trailing, 4)
                    }
                    .scrollIndicators(.hidden)
                } else {
                    EmptyStateView(
                        symbol: "sparkles",
                        title: "AI notes will appear here",
                        subtitle: "Generate notes after recording to create summaries, key concepts, and review questions."
                    )
                    .frame(maxHeight: .infinity)
                }
            }
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("AI Notes")
                    .font(LumoraType.title)
                    .foregroundStyle(LumoraColor.ink)
                Text("Summary, concepts, and review")
                    .font(LumoraType.metadata)
                    .foregroundStyle(LumoraColor.muted)
            }
            Spacer()
            Image(systemName: "sparkles")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(LumoraColor.accent)
        }
    }
}

struct SummaryBlock: View {
    let summary: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label("AI Summary", systemImage: "sparkles")
                .font(LumoraType.section)
                .foregroundStyle(LumoraColor.ink)
            Text(summary)
                .font(LumoraType.body)
                .foregroundStyle(LumoraColor.ink)
                .lineSpacing(5)
                .textSelection(.enabled)
        }
        .padding(16)
        .background(LumoraColor.accent.opacity(0.12), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

struct ConceptGrid: View {
    let concepts: [AIConcept]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Key Concepts")
                .font(LumoraType.section)
            ForEach(Array(concepts.enumerated()), id: \.element.id) { index, concept in
                HStack(alignment: .top, spacing: 10) {
                    Text(String(format: "%02d", index + 1))
                        .font(LumoraType.mono)
                        .foregroundStyle(LumoraColor.accent)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(concept.title)
                            .font(.system(size: 14, weight: .semibold))
                        Text(concept.detail)
                            .font(.system(size: 13))
                            .foregroundStyle(LumoraColor.muted)
                            .lineSpacing(3)
                    }
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white.opacity(0.28), in: RoundedRectangle(cornerRadius: 15, style: .continuous))
            }
        }
    }
}

struct AISectionCard: View {
    let section: AINoteSection
    @State private var isExpanded = true

    var body: some View {
        DisclosureGroup(isExpanded: $isExpanded) {
            VStack(alignment: .leading, spacing: 10) {
                if let emphasis = section.emphasis {
                    Text(emphasis)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(LumoraColor.accent)
                }
                Text(section.body)
                    .font(LumoraType.body)
                    .foregroundStyle(LumoraColor.ink)
                    .lineSpacing(5)
                    .textSelection(.enabled)
            }
            .padding(.top, 10)
        } label: {
            Text(section.title)
                .font(LumoraType.section)
                .foregroundStyle(LumoraColor.ink)
        }
        .padding(16)
        .background(.white.opacity(0.26), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

struct ReviewQuestionsView: View {
    let questions: [ReviewQuestion]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Review Questions")
                .font(LumoraType.section)
            ForEach(Array(questions.enumerated()), id: \.element.id) { index, question in
                HStack(alignment: .top, spacing: 10) {
                    Text("\(index + 1).")
                        .font(LumoraType.metadata)
                        .foregroundStyle(LumoraColor.muted)
                    Text(question.prompt)
                        .font(LumoraType.body)
                        .foregroundStyle(LumoraColor.ink)
                        .lineSpacing(4)
                }
                .padding(.vertical, 4)
            }
        }
        .padding(16)
        .background(.white.opacity(0.22), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}
