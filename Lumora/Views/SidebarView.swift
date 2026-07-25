//
//  SidebarView.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//


import SwiftUI

struct SidebarView: View {
    @EnvironmentObject var viewModel: MainViewModel
    
    var body: some View {
        List(selection: $viewModel.selectedSessionId) {
            Section("Today's Session") {
                NavigationLink(value: viewModel.sessions[0].id) {
                    Label(viewModel.sessions[0].title, systemImage: "doc.text")
                }
            }
            
            Section("Previous Sessions") {
                ForEach(viewModel.sessions.dropFirst()) { session in
                    NavigationLink(value: session.id) {
                        Label(session.title, systemImage: "doc.text")
                    }
                }
            }
            
            Section("Favorites") {
                // Mock favorites
                Label("Design System", systemImage: "star.fill")
                    .foregroundColor(.secondary)
            }
        }
        .listStyle(.sidebar)
        .navigationTitle("Lumora")
    }
}