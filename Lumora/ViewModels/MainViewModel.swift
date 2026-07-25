//
//  MainViewModel.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//

import SwiftUI
import Combine

@MainActor
struct MainViewModel: ObersvableObject {
    @Published var appState: AppState = .ready
    @Published var currentTranscript: String = ""
    @Published var currentNotes: String = ""
    @Published var  selectedSessionId: UUID?
   
    @Published var sessions: [Session] = [
        Session(title: "SwiftUI Architecture", date: Date(), transcript: "Let's discuss MVVM...", aiNotes: "Use MVVM."),
        Session(title: "Python Bridge Planning", date: Date().addingTimeInterval(-86400), transcript: "We will use WebSockets...", aiNotes: "Connect via WS.")
    ]
    
    private let transcriptionService: TranscriptionServiceProtocol
    
    init(transcriptionService: TranscriptionServiceProtocol = MockTranscriptionService()) {
        self.transcriptionService = transcriptionService
    }
    
    func startRecording() {
        guard appState == .ready || appState == .finished else { return }
        appState = .listening
        currentTranscript = "Recording started. simulating live transcription stream from whisper"
    }
    
    func stopRecording() {
        guard appState == .listening else { return }
        appState = .ready
        transcriptionService.stopRecording()
    }
        
    func generateNotes() async {
        appState = .generating
        do {
            let notes = try await transcriptionService.generateNotes(from: currentTranscript)
            withAnimation {
                self.currentNotes = notes
                self.appState = .finished
            }
        } catch {
            self.currentNotes = "Error generating notes."
            self.appState = .ready
        }
    }
}
