//
//  LumoraViewModel.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//

import SwiftUI
import Combine

enum LumoraState {
    case idle, recording, generating
}

@MainActor
class LumoraViewModel: ObservableObject {
    @Published var state: LumoraState = .idle
    @Published var selectedSessionId: UUID? = UUID()
    @Published var liveTranscript: String = ""
    @Published var aiNotes: String = ""
    @Published var elapsedTime: TimeInterval = 0
    
    private var timer: Timer?
    
    func toggleRecording() {
        if state == .idle {
            startRecording()
        } else {
            stopRecording()
        }
    }
    
    private func startRecording() {
        state = .recording
        liveTranscript = "Listening to your brilliant ideas...\n\n"
        elapsedTime = 0
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.elapsedTime += 1
        }
    }
    
    private func stopRecording() {
        state = .idle
        timer?.invalidate()
        timer = nil
        generateNotes()
    }
    
    private func generateNotes() {
        state = .generating
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
                self.aiNotes = "### Concept Synthesized\nThis interface uses SwiftUI to create a premium, glass-like desktop experience."
                self.state = .idle
            }
        }
    }
    
    func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
