//
//  SidebarView.swift
//  Lumora
//

import SwiftUI

struct SidebarView: View {
    @EnvironmentObject private var viewModel: LumoraViewModel
    @Environment(\.openSettings) private var openSettings
    @State private var selectedItem = "Today"

    private let navigation = [
        SidebarNavigationItem(title: "Today", icon: "sun.max"),
        SidebarNavigationItem(title: "Recent Sessions", icon: "clock"),
        SidebarNavigationItem(title: "Favorites", icon: "star"),
        SidebarNavigationItem(title: "Settings", icon: "gearshape")
    ]

    var body: some View {
        GlassPanel(padding: 18, tint: .white.opacity(0.36)) {
            VStack(alignment: .leading, spacing: 18) {
                header
                searchField
                navigationItems
                sessionList
                Spacer(minLength: 12)
                proFooter
            }
        }
        .frame(width: viewModel.isSidebarCollapsed ? 78 : 284)
        .animation(LumoraMotion.sidebar, value: viewModel.isSidebarCollapsed)
    }

    private var header: some View {
        HStack {
            LumoraLogo(compact: viewModel.isSidebarCollapsed)
            Spacer()
            Button {
                viewModel.toggleSidebar()
            } label: {
                Image(systemName: "sidebar.leading")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(LumoraColor.muted)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Toggle sidebar")
        }
    }

    private var searchField: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
            if !viewModel.isSidebarCollapsed {
                Text("Search sessions")
            }
        }
        .font(LumoraType.metadata)
        .foregroundStyle(LumoraColor.muted)
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white.opacity(0.36), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .accessibilityLabel("Search sessions")
    }

    private var navigationItems: some View {
        VStack(spacing: 6) {
            ForEach(navigation) { item in
                SidebarItemView(
                    item: item,
                    isSelected: selectedItem == item.title,
                    isCollapsed: viewModel.isSidebarCollapsed
                ) {
                    if item.title == "Settings" {
                        openSettings()
                    } else {
                        selectedItem = item.title
                    }
                }
            }
        }
    }

    private var sessionList: some View {
        VStack(alignment: .leading, spacing: 8) {
            if !viewModel.isSidebarCollapsed {
                Text("Sessions")
                    .font(LumoraType.metadata)
                    .foregroundStyle(LumoraColor.muted)
                    .padding(.top, 8)
            }

            ForEach(viewModel.sessions) { session in
                SessionRow(session: session, isCollapsed: viewModel.isSidebarCollapsed, isSelected: viewModel.selectedSessionID == session.id) {
                    viewModel.select(session)
                }
            }
        }
    }

    private var proFooter: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(viewModel.isSidebarCollapsed ? "Pro" : "Lumora Pro")
                .font(LumoraType.section)
            if !viewModel.isSidebarCollapsed {
                Text("Unlimited AI context")
                    .font(LumoraType.metadata)
                    .foregroundStyle(LumoraColor.muted)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white.opacity(0.32), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}
