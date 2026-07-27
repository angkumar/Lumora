//
//  RecordingStatus.swift
//  Lumora
//

import SwiftUI

enum RecordingStatus: Equatable {
    case ready
    case listening
    case generating
    case finished

    var title: String {
        switch self {
        case .ready: "Ready"
        case .listening: "Listening..."
        case .generating: "Generating Notes..."
        case .finished: "Finished"
        }
    }

    var color: Color {
        switch self {
        case .ready: LumoraColor.statusReady
        case .listening: LumoraColor.statusListening
        case .generating: LumoraColor.statusGenerating
        case .finished: LumoraColor.statusFinished
        }
    }
}
