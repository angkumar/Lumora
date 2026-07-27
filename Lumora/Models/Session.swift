//
//  Session.swift
//  Lumora
//

import Foundation

struct Session: Identifiable, Equatable {
    let id: UUID
    var title: String
    var date: Date
    var duration: TimeInterval
    var isFavorite: Bool
    var transcript: [TranscriptSegment]
    var notes: AINotes?

    var wordCount: Int {
        transcript.reduce(0) { total, segment in
            total + segment.text.split { $0.isWhitespace || $0.isNewline }.count
        }
    }

    static let today = Session(
        id: UUID(),
        title: "Today’s Lecture",
        date: .now,
        duration: 0,
        isFavorite: false,
        transcript: [],
        notes: nil
    )
}

struct TranscriptSegment: Identifiable, Equatable {
    let id: UUID
    var timestamp: TimeInterval
    var speaker: String?
    var text: String
    var isFinal: Bool

    init(
        id: UUID = UUID(),
        timestamp: TimeInterval,
        speaker: String? = nil,
        text: String,
        isFinal: Bool = true
    ) {
        self.id = id
        self.timestamp = timestamp
        self.speaker = speaker
        self.text = text
        self.isFinal = isFinal
    }
}

struct AINotes: Equatable {
    var summary: String
    var keyConcepts: [AIConcept]
    var sections: [AINoteSection]
    var reviewQuestions: [ReviewQuestion]
}

struct AIConcept: Identifiable, Equatable {
    let id = UUID()
    var title: String
    var detail: String
}

struct AINoteSection: Identifiable, Equatable {
    let id = UUID()
    var title: String
    var body: String
    var emphasis: String?
}

struct ReviewQuestion: Identifiable, Equatable {
    let id = UUID()
    var prompt: String
}
