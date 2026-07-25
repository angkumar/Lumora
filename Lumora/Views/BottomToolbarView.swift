////
////  BottomToolbarView.swift
////  Lumora
////
////  Created by Angad Kumar on 7/25/26.
////
//
//
//import SwiftUI
//
//struct BottomToolbarView: View {
//    @EnvironmentObject var viewModel: LumoraViewModel
//    
//    var body: some View {
//        HStack(spacing: 16) {
//            ActionButton(
//                title: "Start Recording",
//                icon: "mic.fill",
//                color: .red,
//                isDisabled: viewModel.appState == .listening || viewModel.appState == .generating
//            ) {
//                viewModel.startRecording()
//            }
//            
//            ActionButton(
//                title: "Stop",
//                icon: "stop.fill",
//                color: .primary,
//                isDisabled: viewModel.appState != .listening
//            ) {
//                viewModel.stopRecording()
//            }
//            
//            Spacer()
//            
//            ActionButton(
//                title: "Generate Notes",
//                icon: "sparkles",
//                color: .blue,
//                isDisabled: viewModel.appState == .generating || viewModel.currentTranscript.isEmpty
//            ) {
//                Task {
//                    await viewModel.generateNotes()
//                }
//            }
//        }
//        .padding(.horizontal, 24)
//        .padding(.vertical, 16)
//        .background(.ultraThinMaterial)
//        .overlay(Rectangle().frame(width: nil, height: 1, alignment: .top).foregroundColor(Color(NSColor.separatorColor)), alignment: .top)
//    }
//}
//
//// MARK: - Reusable Button Component
//struct ActionButton: View {
//    let title: String
//    let icon: String
//    let color: Color
//    let isDisabled: Bool
//    let action: () -> Void
//    
//    @State private var isHovering = false
//    
//    var body: some View {
//        Button(action: action) {
//            HStack {
//                Image(systemName: icon)
//                Text(title)
//            }
//            .font(.system(size: 14, weight: .medium))
//            .padding(.horizontal, 16)
//            .padding(.vertical, 10)
//            .foregroundColor(isDisabled ? .secondary : color)
//            .background(
//                RoundedRectangle(cornerRadius: 8, style: .continuous)
//                    .fill(isHovering && !isDisabled ? color.opacity(0.1) : Color.clear)
//            )
//            .contentShape(Rectangle())
//        }
//        .buttonStyle(.plain)
//        .disabled(isDisabled)
//        .onHover { hovering in
//            withAnimation(.easeInOut(duration: 0.2)) {
//                isHovering = hovering
//            }
//        }
//    }
//}
