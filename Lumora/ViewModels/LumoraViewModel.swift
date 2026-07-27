//
//  LumoraViewModel.swift
//  Lumora
//

import SwiftUI
import Combine

@MainActor
final class LumoraViewModel: ObservableObject {
    @Published private(set) var status: RecordingStatus = .ready
    @Published private(set) var sessions: [Session] = [.today]
    @Published var selectedSessionID: Session.ID?
    @Published private(set) var elapsedTime: TimeInterval = 0
    @Published private(set) var isSidebarCollapsed = false

    private let services: LumoraServiceContainer
    private var recordingTask: Task<Void, Never>?
    private var timerTask: Task<Void, Never>?

    init(services: LumoraServiceContainer? = nil) {
        self.services = services ?? LumoraServiceContainer.mock
        selectedSessionID = sessions.first?.id
        Task { await loadSessions() }
    }

    var selectedSession: Session {
        sessions.first { $0.id == selectedSessionID } ?? sessions[0]
    }

    var transcript: [TranscriptSegment] {
        selectedSession.transcript
    }

    var notes: AINotes? {
        selectedSession.notes
    }

    var canStartRecording: Bool {
        status == .ready || status == .finished
    }

    var canStopRecording: Bool {
        status == .listening
    }

    var canGenerateNotes: Bool {
        !transcript.isEmpty && status != .generating
    }

    func loadSessions() async {
        let loaded = await services.sessions.loadSessions()
        guard !loaded.isEmpty else { return }
        sessions = loaded
        selectedSessionID = loaded.first?.id
    }

    func select(_ session: Session) {
        selectedSessionID = session.id
    }

    func toggleSidebar() {
        withAnimation(LumoraMotion.sidebar) {
            isSidebarCollapsed.toggle()
        }
    }

    func startRecording() async {
        guard canStartRecording else { return }
        status = .listening
        elapsedTime = 0
        updateSelectedSession { session in
            session.transcript.removeAll()
            session.notes = nil
            session.duration = 0
        }

        startTimer()

        do {
            let stream = try await services.transcription.startRecording()
            recordingTask = Task { [weak self] in
                for await segment in stream {
                    self?.append(segment)
                }
            }
        } catch {
            status = .ready
        }
    }

    func stopRecording() async {
        guard canStopRecording else { return }
        recordingTask?.cancel()
        timerTask?.cancel()
        try? await services.transcription.stopRecording()
        updateSelectedSession { $0.duration = elapsedTime }
        status = .finished
    }

    func generateNotes() async {
        guard canGenerateNotes else { return }
        status = .generating
        do {
            let generated = try await services.notes.generateNotes(from: transcript)
            withAnimation(LumoraMotion.appear) {
                updateSelectedSession { $0.notes = generated }
                status = .finished
            }
            await services.sessions.save(selectedSession)
        } catch {
            status = .finished
        }
    }

    func formattedTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    private func append(_ segment: TranscriptSegment) {
        withAnimation(LumoraMotion.appear) {
            updateSelectedSession { $0.transcript.append(segment) }
        }
    }

    private func startTimer() {
        timerTask?.cancel()
        timerTask = Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1))
                await MainActor.run {
                    self?.elapsedTime += 1
                }
            }
        }
    }

    private func updateSelectedSession(_ update: (inout Session) -> Void) {
        guard let selectedSessionID,
              let index = sessions.firstIndex(where: { $0.id == selectedSessionID }) else { return }
        update(&sessions[index])
    }
}
