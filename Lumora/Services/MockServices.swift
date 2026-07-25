//
//  MockServices.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//

import Foundation

protocol TranscriptionServiceProtocol {
    func startRecording()
    func stopRecording()
    func generateNotes(from transcript: String) async throws -> String
}

class MockTranscriptionService: TranscriptionServiceProtocol {
    func startRecording() {
        print("Backend: Recording started")
    }
    
    func stopRecording() {
        print("Backend: Recording stopped")
    }
    
    func generateNotes(from transcript: String) async throws -> String {
        
        try await Task.sleep(nanoseconds: 2_000_000_000)
        return """
            #Summary
            """
    }

}

