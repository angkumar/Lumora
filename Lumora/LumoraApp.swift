//
//  LumoraApp.swift
//  Lumora
//

import SwiftUI

@main
struct LumoraApp: App {
    @StateObject private var viewModel = LumoraViewModel()
    @AppStorage("themePreference") private var themePreference = "System"

    var body: some Scene {
        WindowGroup {
            LumoraRootView()
                .environmentObject(viewModel)
                .preferredColorScheme(colorScheme)
                .frame(minWidth: 1080, minHeight: 720)
        }
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentMinSize)
        .commands {
            CommandMenu("Recording") {
                Button("Start Recording") {
                    Task { await viewModel.startRecording() }
                }
                .keyboardShortcut("r", modifiers: .command)
                .disabled(!viewModel.canStartRecording)

                Button("Stop Recording") {
                    Task { await viewModel.stopRecording() }
                }
                .keyboardShortcut(".", modifiers: .command)
                .disabled(!viewModel.canStopRecording)

                Button("Generate Notes") {
                    Task { await viewModel.generateNotes() }
                }
                .keyboardShortcut("g", modifiers: .command)
                .disabled(!viewModel.canGenerateNotes)
            }
        }

        Settings {
            SettingsView()
                .preferredColorScheme(colorScheme)
        }
    }

    private var colorScheme: ColorScheme? {
        switch themePreference {
        case "Light": .light
        case "Dark": .dark
        default: nil
        }
    }
}
