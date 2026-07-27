//
//  DesignSystem.swift
//  Lumora
//

import SwiftUI

enum LumoraColor {
    static let cream = Color(hex: 0xFAF8F3)
    static let creamWhite = Color(hex: 0xFFF6EC)
    static let softBlue = Color(hex: 0xF2F8FF)
    static let frostedWhite = Color.white.opacity(0.50)
    static let accent = Color(hex: 0x78B7FF)
    static let babyBlueHighlight = Color(hex: 0xBFE2FF)
    static let cyan = Color(hex: 0x9DE7FF)
    static let coral = Color(hex: 0xFF6B6B)
    static let green = Color(hex: 0x4CCB8A)
    static let ink = Color(hex: 0x111111)
    static let muted = Color(hex: 0x707070)

    static let statusReady = green
    static let statusListening = Color(hex: 0xF5A524)
    static let statusGenerating = accent
    static let statusFinished = muted
}

enum LumoraType {
    static let brand = Font.system(size: 22, weight: .semibold, design: .rounded)
    static let display = Font.system(size: 30, weight: .semibold, design: .rounded)
    static let title = Font.system(size: 22, weight: .semibold, design: .rounded)
    static let section = Font.system(size: 15, weight: .semibold)
    static let body = Font.system(size: 15, weight: .regular)
    static let bodyLarge = Font.system(size: 17, weight: .regular)
    static let metadata = Font.system(size: 12, weight: .medium)
    static let mono = Font.system(size: 14, weight: .medium, design: .monospaced)
}

enum LumoraSpacing {
    static let xs: CGFloat = 6
    static let sm: CGFloat = 10
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
    static let xxl: CGFloat = 44
}

enum LumoraRadius {
    static let sm: CGFloat = 12
    static let md: CGFloat = 18
    static let lg: CGFloat = 28
    static let xl: CGFloat = 34
}

enum LumoraMotion {
    static let hover = Animation.spring(response: 0.28, dampingFraction: 0.82)
    static let appear = Animation.spring(response: 0.44, dampingFraction: 0.86)
    static let sidebar = Animation.spring(response: 0.36, dampingFraction: 0.88)
    static let gentle = Animation.easeInOut(duration: 0.32)
}

extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xff) / 255,
            green: Double((hex >> 8) & 0xff) / 255,
            blue: Double(hex & 0xff) / 255,
            opacity: alpha
        )
    }
}

struct GlassSurface: ViewModifier {
    var radius: CGFloat = LumoraRadius.lg
    var tint: Color = LumoraColor.frostedWhite
    var shadowOpacity: Double = 0.08

    func body(content: Content) -> some View {
        content
            .background(.ultraThinMaterial)
            .background(tint)
            .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .strokeBorder(.white.opacity(0.58), lineWidth: 1)
            }
            .shadow(color: .black.opacity(shadowOpacity), radius: 26, x: 0, y: 18)
            .shadow(color: LumoraColor.accent.opacity(0.12), radius: 18, x: 0, y: 8)
    }
}

extension View {
    func glassSurface(
        radius: CGFloat = LumoraRadius.lg,
        tint: Color = LumoraColor.frostedWhite,
        shadowOpacity: Double = 0.08
    ) -> some View {
        modifier(GlassSurface(radius: radius, tint: tint, shadowOpacity: shadowOpacity))
    }
}
