//
//  SidebarView.swift
//  Lumora
//
//  Created by Angad Kumar on 7/25/26.
//


import SwiftUI

struct SidebarView: View {
    @EnvironmentObject var viewModel: LumoraViewModel
    @State private var hoveredItem: String? = nil
    
    let menuItems = ["Today", "Recent", "Favorites", "Settings"]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Brand Header
            HStack(spacing: 12) {
                Image(systemName: "sparkles")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(DesignSystem.babyBlue)
                    .background(
                        Circle().fill(DesignSystem.textDark).frame(width: 36, height: 36)
                    )
                Text("Lumora")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundColor(DesignSystem.textDark)
            }
            .padding(.bottom, 20)
            
            // Menu Items
            VStack(alignment: .leading, spacing: 8) {
                ForEach(menuItems, id: \.self) { item in
                    SidebarItem(
                        title: item,
                        icon: iconFor(item),
                        isSelected: item == "Today",
                        isHovered: hoveredItem == item
                    )
                    .onHover { hover in
                        withAnimation(.easeInOut(duration: 0.2)) {
                            hoveredItem = hover ? item : nil
                        }
                    }
                }
            }
            
            Spacer()
            
            // Storage/Pro Indicator
            VStack(alignment: .leading, spacing: 4) {
                Text("Lumora Pro")
                    .font(.system(size: 13, weight: .bold))
                Text("Unlimited AI context")
                    .font(.system(size: 12))
                    .foregroundColor(DesignSystem.textMuted)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.white.opacity(0.4))
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .padding(24)
        .frame(width: 260)
        .frame(maxHeight: .infinity)
        .liquidGlass(radius: DesignSystem.cornerRadiusLarge)
        .padding(.vertical, 24)
        .padding(.leading, 24)
    }
    
    private func iconFor(_ item: String) -> String {
        switch item {
        case "Today": return "sun.max.fill"
        case "Recent": return "clock.fill"
        case "Favorites": return "star.fill"
        case "Settings": return "gearshape.fill"
        default: return "circle"
        }
    }
}

struct SidebarItem: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let isHovered: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .medium))
            Text(title)
                .font(.system(size: 15, weight: .medium))
            Spacer()
        }
        .foregroundColor(isSelected ? .white : (isHovered ? DesignSystem.textDark : DesignSystem.textMuted))
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            ZStack {
                if isSelected {
                    DesignSystem.textDark
                } else if isHovered {
                    Color.white.opacity(0.6)
                }
            }
        )
        .clipShape(RoundedRectangle(cornerRadius: DesignSystem.cornerRadiusMedium, style: .continuous))
    }
}
