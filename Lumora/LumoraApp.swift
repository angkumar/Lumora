//
//  LumoraApp.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//

import SwiftUI

@main
struct LumoraApp: App {
    @StateObject private var viewModel = MainViewModel()
    @AppStorage("themePreference") private var themePreference: String = "System"
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
                .preferredColorScheme(colorScheme)
                // Adds a beautiful native unified titlebar
                .onAppear {
                    NSWindow.allowsAutomaticWindowTabbing = false
                }
        }
        .windowToolbarStyle(.unified(showsTitle: false))
        .commands {
            LumoraCommands(viewModel: viewModel)
        }
        
        Settings {
            SettingsView()
        }
    }
    
    private var colorScheme: ColorScheme? {
        switch themePreference {
        case "Light": return .light
        case "Dark": return .dark
        default: return nil
        }
    }
}

// MARK: - Keyboard Shortcuts
struct LumoraCommands: Commands {
    @ObservedObject var viewModel: MainViewModel
    
    var body: some Commands {
        CommandGroup(replacing: .newItem) {
            Button("Start Recording") {
                viewModel.startRecording()
            }
            .keyboardShortcut("R", modifiers: .command)
            
            Button("Stop Recording") {
                viewModel.stopRecording()
            }
            .keyboardShortcut(".", modifiers: .command)
            
            Button("Generate Notes") {
                Task { await viewModel.generateNotes() }
            }
            .keyboardShortcut("G", modifiers: .command)
        }
    }
}
