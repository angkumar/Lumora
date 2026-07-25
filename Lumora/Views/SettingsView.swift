//
//  SettingsView.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//


import SwiftUI

struct SettingsView: View {
    @AppStorage("whisperModel") private var whisperModel = "Medium"
    @AppStorage("lmStudioUrl") private var lmStudioUrl = "http://localhost:1234/v1"
    @AppStorage("themePreference") private var themePreference = "System"
    @AppStorage("autoSave") private var autoSave = true
    @AppStorage("exportFormat") private var exportFormat = "Markdown"
    
    var body: some View {
        TabView {
            Form {
                Section {
                    Picker("Whisper Model", selection: $whisperModel) {
                        Text("Tiny").tag("Tiny")
                        Text("Base").tag("Base")
                        Text("Small").tag("Small")
                        Text("Medium").tag("Medium")
                    }
                    
                    TextField("LM Studio URL", text: $lmStudioUrl)
                }
            }
            .padding(20)
            .tabItem {
                Label("AI Model", systemImage: "cpu")
            }
            
            Form {
                Section {
                    Picker("Theme", selection: $themePreference) {
                        Text("System").tag("System")
                        Text("Light").tag("Light")
                        Text("Dark").tag("Dark")
                    }
                    
                    Toggle("Enable Auto-save", isOn: $autoSave)
                    
                    Picker("Export Format", selection: $exportFormat) {
                        Text("Markdown").tag("Markdown")
                        Text("PDF").tag("PDF")
                        Text("Word").tag("Word")
                    }
                }
            }
            .padding(20)
            .tabItem {
                Label("General", systemImage: "gearshape")
            }
        }
        .frame(width: 450, height: 250)
    }
}