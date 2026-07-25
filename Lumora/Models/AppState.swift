//
//  AppState.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//


import Foundation
import SwiftUI

enum AppState: String {
    case ready = "Ready"
    case listening = "Listening..."
    case generating = "Generating Notes..."
    case finished = "Finished"
    
    var color: Color {
        switch self {
        case .ready: return .gray
        case .listening: return .orange
        case .generating: return .blue
        case .finished: return .green
        }
    }
}

struct Session: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var date: Date
    var transcript: String
    var aiNotes: String
}