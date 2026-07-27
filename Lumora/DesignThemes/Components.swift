//
//  Components.swift
//  Lumora
//

import SwiftUI

struct LumoraLogo: View {
    var compact = false

    var body: some View {
        HStack(spacing: LumoraSpacing.sm) {
            ZStack {
                Circle()
                    .fill(LumoraColor.ink)
                Image(systemName: "sparkles")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(LumoraColor.accent)
            }
            .frame(width: 34, height: 34)
            .accessibilityHidden(true)

            if !compact {
                Text("Lumora")
                    .font(LumoraType.brand)
                    .foregroundStyle(LumoraColor.ink)
            }
        }
        .accessibilityLabel("Lumora")
    }
}

struct GlassPanel<Content: View>: View {
    var padding: CGFloat = LumoraSpacing.lg
    var tint: Color = LumoraColor.frostedWhite
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(padding)
            .glassSurface(tint: tint)
    }
}

struct HoverScaleButtonStyle: ButtonStyle {
    var background: Color
    var foreground: Color
    var isProminent = false
    var isHovered = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 15, weight: .semibold))
            .foregroundStyle(foreground)
            .padding(.horizontal, 22)
            .padding(.vertical, 14)
            .background(background)
            .clipShape(Capsule())
            .overlay {
                Capsule().strokeBorder(.white.opacity(isProminent ? 0.34 : 0.62), lineWidth: 1)
            }
            .brightness(isHovered ? 0.035 : 0)
            .shadow(
                color: (isHovered ? LumoraColor.accent : background).opacity(isHovered ? 0.34 : (isProminent ? 0.24 : 0.10)),
                radius: isHovered ? 22 : 14,
                x: 0,
                y: isHovered ? 12 : 7
            )
            .offset(y: isHovered && !configuration.isPressed ? -2 : 0)
            .scaleEffect(configuration.isPressed ? 0.97 : (isHovered ? 1.035 : 1))
            .animation(LumoraMotion.hover, value: configuration.isPressed)
            .animation(LumoraMotion.hover, value: isHovered)
    }
}

struct LumoraActionButton: View {
    enum Role {
        case primary, secondary, danger
    }

    let title: String
    let icon: String
    var role: Role = .secondary
    var isDisabled = false
    let action: () -> Void

    @State private var isHovered = false

    private var background: Color {
        switch role {
        case .primary: isHovered ? LumoraColor.babyBlueHighlight : LumoraColor.ink
        case .secondary: isHovered ? LumoraColor.babyBlueHighlight.opacity(0.72) : .white.opacity(0.36)
        case .danger: isHovered ? LumoraColor.babyBlueHighlight : LumoraColor.coral
        }
    }

    private var foreground: Color {
        if isHovered { return LumoraColor.ink }
        return role == .secondary ? LumoraColor.ink : .white
    }

    var body: some View {
        Button(action: action) {
            Label(title, systemImage: icon)
                .labelStyle(.titleAndIcon)
        }
        .buttonStyle(HoverScaleButtonStyle(background: background, foreground: foreground, isProminent: role != .secondary, isHovered: isHovered))
        .opacity(isDisabled ? 0.42 : 1)
        .disabled(isDisabled)
        .onHover { hovering in
            withAnimation(LumoraMotion.hover) { isHovered = hovering }
        }
        .accessibilityLabel(title)
    }
}

struct StatusIndicatorView: View {
    let status: RecordingStatus
    @State private var isPulsing = false

    var body: some View {
        HStack(spacing: 8) {
            Circle()
                .fill(status.color)
                .frame(width: 8, height: 8)
                .scaleEffect(status == .listening && isPulsing ? 1.55 : 1)
                .opacity(status == .listening && isPulsing ? 0.48 : 1)
            Text(status.title)
                .font(LumoraType.metadata)
                .foregroundStyle(LumoraColor.muted)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(.white.opacity(0.34), in: Capsule())
        .onAppear { isPulsing = true }
        .animation(status == .listening ? .easeInOut(duration: 0.9).repeatForever(autoreverses: true) : .default, value: isPulsing)
        .accessibilityLabel("Status: \(status.title)")
    }
}

struct WaveformView: View {
    let isActive: Bool
    @State private var levels = [0.28, 0.72, 0.44, 0.90, 0.56, 0.78, 0.34]

    var body: some View {
        HStack(alignment: .center, spacing: 5) {
            ForEach(levels.indices, id: \.self) { index in
                Capsule()
                    .fill(LumoraColor.coral.gradient)
                    .frame(width: 5, height: 34 * levels[index])
            }
        }
        .frame(height: 38)
        .task(id: isActive) {
            while isActive && !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(170))
                withAnimation(LumoraMotion.hover) {
                    levels = levels.map { _ in Double.random(in: 0.24...1) }
                }
            }
        }
        .accessibilityLabel(isActive ? "Live audio waveform" : "Inactive audio waveform")
    }
}
