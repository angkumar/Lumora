//
//  Components.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//

import SwiftUI
import Combine

// MARK: - Floating Button
struct GlassButton: View {
    let title: String
    let icon: String
    let isPrimary: Bool
    let color: Color
    let action: () -> Void
    
    @State private var isHovered = false
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            withAnimation(DesignSystem.springBouncy) {
                isPressed = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    isPressed = false
                    action()
                }
            }
        }) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .medium))
                Text(title)
                    .font(.system(size: 15, weight: .medium, design: .rounded))
            }
            .foregroundColor(isPrimary ? .white : DesignSystem.textDark)
            .padding(.horizontal, 24)
            .padding(.vertical, 14)
            .background(
                Group {
                    if isPrimary {
                        color
                    } else {
                        Color.white.opacity(isHovered ? 0.6 : 0.3)
                    }
                }
            )
            .clipShape(Capsule())
            .overlay(
                Capsule().stroke(Color.white.opacity(0.5), lineWidth: 1)
            )
            .shadow(color: color.opacity(isHovered ? 0.3 : 0.1), radius: 10, x: 0, y: 4)
            .scaleEffect(isPressed ? 0.95 : (isHovered ? 1.02 : 1.0))
        }
        .buttonStyle(.plain)
        .onHover { hover in
            withAnimation(DesignSystem.springSmooth) { isHovered = hover }
        }
    }
}

// MARK: - Animated Waveform
struct WaveformView: View {
    let isRecording: Bool
    @State private var heights: [CGFloat] = Array(repeating: 4, count: 5)
    let timer = Timer.publish(every: 0.15, on: .main, in: .common).autoconnect()
    
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<5, id: \.self) { index in
                Capsule()
                    .fill(DesignSystem.accentRecord)
                    .frame(width: 4, height: isRecording ? heights[index] : 4)
                    .animation(DesignSystem.springBouncy, value: heights[index])
            }
        }
        .onReceive(timer) { _ in
            if isRecording {
                for i in 0..<5 {
                    heights[i] = CGFloat.random(in: 8...24)
                }
            } else {
                heights = Array(repeating: 4, count: 5)
            }
        }
    }
}
