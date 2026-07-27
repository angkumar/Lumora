//
//  LumoraServices.swift
//  Lumora
//

import Foundation

protocol TranscriptionServicing {
    func startRecording() async throws -> AsyncStream<TranscriptSegment>
    func stopRecording() async throws
}

protocol NotesGenerating {
    func generateNotes(from transcript: [TranscriptSegment]) async throws -> AINotes
}

protocol SessionStoring {
    func loadSessions() async -> [Session]
    func save(_ session: Session) async
}

protocol PythonBridgeServicing {
    func connect() async throws
}

protocol LMStudioServicing {
    func healthCheck(url: URL) async throws -> Bool
}

struct LumoraServiceContainer {
    var transcription: TranscriptionServicing
    var notes: NotesGenerating
    var sessions: SessionStoring
    var pythonBridge: PythonBridgeServicing
    var lmStudio: LMStudioServicing

    static let mock = LumoraServiceContainer(
        transcription: MockTranscriptionService(),
        notes: MockNotesService(),
        sessions: MockSessionStore(),
        pythonBridge: PythonBridgeService(),
        lmStudio: LMStudioService()
    )
}

final class PythonBridgeService: PythonBridgeServicing {
    func connect() async throws {
        // Future bridge: local WebSocket or IPC connection to the Python backend.
    }
}

final class LMStudioService: LMStudioServicing {
    func healthCheck(url: URL) async throws -> Bool {
        // Future network call: validate local LM Studio availability.
        true
    }
}
