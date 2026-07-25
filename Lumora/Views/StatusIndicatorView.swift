////
////  StatusIndicatorView.swift
////  Lumora
////
////  Created by Angad Kumar on 7/25/26.
////
//
//
//import SwiftUI
//
//struct StatusIndicatorView: View {
//    let state: AppState
//    @State private var pulse = false
//    
//    var body: some View {
//        HStack(spacing: 6) {
//            Circle()
//                .fill(state.color)
//                .frame(width: 8, height: 8)
//                .scaleEffect(state == .listening && pulse ? 1.4 : 1.0)
//                .opacity(state == .listening && pulse ? 0.6 : 1.0)
//                .animation(
//                    state == .listening ? Animation.easeInOut(duration: 0.8).repeatForever(autoreverses: true) : .default,
//                    value: pulse
//                )
//            
//            Text(state.rawValue)
//                .font(.caption)
//                .foregroundColor(.secondary)
//        }
//        .onAppear {
//            pulse = true
//        }
//        .onChange(of: state) { _ in
//            pulse = state == .listening
//        }
//    }
//}
