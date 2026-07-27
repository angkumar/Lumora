//
//  SidebarComponents.swift
//  Lumora
//

import SwiftUI

struct SidebarNavigationItem: Identifiable {
    let id = UUID()
    var title: String
    var icon: String
}

struct SidebarItemView: View {
    let item: SidebarNavigationItem
    let isSelected: Bool
    let isCollapsed: Bool
    let action: () -> Void
    @State private var isHovered = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: item.icon)
                    .frame(width: 18)
                if !isCollapsed {
                    Text(item.title)
                    Spacer()
                }
            }
            .font(.system(size: 14, weight: .semibold))
            .foregroundStyle(isSelected ? .white : LumoraColor.muted)
            .padding(.horizontal, 12)
            .padding(.vertical, 11)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(itemBackground, in: RoundedRectangle(cornerRadius: 15, style: .continuous))
        }
        .buttonStyle(.plain)
        .onHover { hovering in
            withAnimation(LumoraMotion.hover) { isHovered = hovering }
        }
        .accessibilityLabel(item.title)
    }

    private var itemBackground: Color {
        if isSelected { return isHovered ? LumoraColor.babyBlueHighlight : LumoraColor.ink }
        return isHovered ? LumoraColor.babyBlueHighlight.opacity(0.58) : .white.opacity(0)
    }
}

struct SessionRow: View {
    let session: Session
    let isCollapsed: Bool
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: session.isFavorite ? "star.fill" : "doc.text")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(session.isFavorite ? LumoraColor.accent : LumoraColor.muted)
                    .frame(width: 18)

                if !isCollapsed {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(session.title)
                            .font(.system(size: 13, weight: .semibold))
                            .lineLimit(1)
                        Text(session.date, style: .date)
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(LumoraColor.muted)
                    }
                    Spacer()
                }
            }
            .foregroundStyle(LumoraColor.ink)
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white.opacity(isSelected ? 0.42 : 0.16), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(session.title)
    }
}
