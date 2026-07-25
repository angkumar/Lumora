//
//  DesignSystem.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//

import SwiftUI

enum DesignSystem {
    static let softCream = Color(red: 0.98, green: 0.97, blue: 0.95)
    static let warmWhite = Color(red: 0.99, green: 0.99, blue: 0.99)
    static let babyBlue = Color(red: 0.88, green: 0.94, blue: 0.99)
    static let softCyan = Color(red: 0.85, green: 0.95, blue: 0.96)
    static let glassBlue = Color(red: 0.93, green: 0.96, blue: 0.99).opacity(0.6)
        
    static let textDark = Color(red: 0.1, green: 0.1, blue: 0.12)
    static let textMuted = Color(red: 0.4, green: 0.4, blue: 0.45)
        
    static let accentRecord = Color(red: 0.96, green: 0.45, blue: 0.45)
    static let accentSuccess = Color(red: 0.35, green: 0.8, blue: 0.55)
        
    // MARK: - Spacing & Geometry
    static let cornerRadiusLarge: CGFloat = 32
    static let cornerRadiusMedium: CGFloat = 20
    static let cornerRadiusSmall: CGFloat = 12
        
    // MARK: - Animations
    static let springSmooth = Animation.spring(response: 0.4, dampingFraction: 0.75, blendDuration: 0)
    static let springBouncy = Animation.spring(response: 0.3, dampingFraction: 0.6, blendDuration: 0)
}

struct LiquidGlassModifier: ViewModifier {
    var radius: CGFloat
    var opacity: Double = 0.5
    
    func body(content: Content) -> some View {
        content
            .background(.ultraThinMaterial)
            .background(Color.white.opacity(opacity))
            .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .stroke(LinearGradient(
                        colors: [.white.opacity(0.8), .white.opacity(0.2)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.04), radius: 30, x: 0, y: 15)
            .shadow(color: DesignSystem.babyBlue.opacity(0.3), radius: 15, x: 0, y: 5)
    }
}

extension View {
    func liquidGlass(radius: CGFloat = DesignSystem.cornerRadiusLarge, opacity: Double = 0.5) -> some View {
        self.modifier(LiquidGlassModifier(radius: radius, opacity: opacity))
    }
}
