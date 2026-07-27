//
//  MockServices.swift
//  Lumora
//

import Foundation

final class MockTranscriptionService: TranscriptionServicing {
    private let sampleLines = [
        "The professor frames attention as the scarce resource in modern learning systems.",
        "She contrasts passive note taking with synthesis, where students rewrite ideas in their own language.",
        "A useful lecture note captures claims, evidence, examples, and questions for later review.",
        "The class connects memory consolidation to retrieval practice and spaced repetition.",
        "The final point is that great tools should reduce friction without removing the learner’s agency."
    ]

    func startRecording() async throws -> AsyncStream<TranscriptSegment> {
        AsyncStream { continuation in
            let lines = sampleLines
            Task {
                for (index, line) in lines.enumerated() {
                    try? await Task.sleep(for: .seconds(index == 0 ? 1 : 3))
                    continuation.yield(
                        TranscriptSegment(
                            timestamp: TimeInterval(index * 18 + 4),
                            speaker: index.isMultiple(of: 2) ? "Professor" : nil,
                            text: line,
                            isFinal: true
                        )
                    )
                }
            }
        }
    }

    func stopRecording() async throws { }
}

final class MockNotesService: NotesGenerating {
    func generateNotes(from transcript: [TranscriptSegment]) async throws -> AINotes {
        try await Task.sleep(for: .seconds(2))
        return AINotes(
            summary: "The session explains how better lecture notes turn raw information into durable understanding. The central idea is that students learn more when transcription, synthesis, and review questions work together.",
            keyConcepts: [
                AIConcept(title: "Attention", detail: "The limiting resource that determines what becomes usable knowledge."),
                AIConcept(title: "Synthesis", detail: "Transforming lecture material into organized ideas, not just copying words."),
                AIConcept(title: "Retrieval Practice", detail: "Reviewing by answering questions strengthens long-term memory.")
            ],
            sections: [
                AINoteSection(title: "Core Argument", body: "Useful notes capture claims, evidence, examples, and open questions. This gives students a reusable study artifact instead of a passive transcript.", emphasis: "Notes should become a learning system."),
                AINoteSection(title: "Study Strategy", body: "The lecture recommends combining concise summaries with spaced review and active recall. AI can reduce friction, but the learner still needs to decide what matters.", emphasis: nil)
            ],
            reviewQuestions: [
                ReviewQuestion(prompt: "Why is synthesis more valuable than raw transcription?"),
                ReviewQuestion(prompt: "How does retrieval practice improve memory consolidation?"),
                ReviewQuestion(prompt: "What should a high-quality lecture note preserve?")
            ]
        )
    }
}

final class MockSessionStore: SessionStoring {
    func loadSessions() async -> [Session] {
        [
            Session.today,
            Session(id: UUID(), title: "Cognitive Science Seminar", date: .now.addingTimeInterval(-86_400), duration: 2520, isFavorite: true, transcript: [], notes: nil),
            Session(id: UUID(), title: "Biology 204 Review", date: .now.addingTimeInterval(-172_800), duration: 3180, isFavorite: false, transcript: [], notes: nil)
        ]
    }

    func save(_ session: Session) async { }
}
