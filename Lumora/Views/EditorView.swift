//
//  EditorView.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//

import SwiftUI

struct EditorView: View {
    @EnvironmentObject var viewModel: MainViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            // Top: Transcript
            VStack(alignment: .leading, spacing: 8) {
                Text("Live Transcript")
                    .font(.headline)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                
                TextEditor(text: $viewModel.currentTranscript)
                    .font(.system(.body, design: .default))
                    .padding(.horizontal, 20)
                    .scrollContentBackground(.hidden) // Allows native backgrounds to show
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            Divider()
            
            // Middle: AI Notes
            VStack(alignment: .leading, spacing: 8) {
                Text("AI Notes")
                    .font(.headline)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 24)
                    .padding(.top, 16)
                
                TextEditor(text: $viewModel.currentNotes)
                    .font(.system(.body, design: .monospaced)) // Monospaced for Markdown feel
                    .padding(.horizontal, 20)
                    .scrollContentBackground(.hidden)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            // Bottom Toolbar
            BottomToolbarView()
        }
        .background(Color(NSColor.textBackgroundColor))
    }
}

#Preview {
    EditorView()
}
