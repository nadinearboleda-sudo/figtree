import SwiftUI

struct TabBarView: View {
    @Environment(AppState.self) private var appState
    @Environment(AppRouter.self) private var router
    @Environment(\.theme) private var theme
    @Environment(\.layout) private var layout

    var body: some View {
        HStack(spacing: 0) {
            tabButton(tab: .home,     icon: "house",          label: "Home")
            tabButton(tab: .discover, icon: "safari",         label: "Discover")
            createButton
            tabButton(tab: .calendar, icon: "calendar",       label: "Calendar")
            tabButton(tab: .profile,  icon: "person",         label: "Profile")
        }
        .frame(height: 60)
        .background(
            theme.surface
                .shadow(color: theme.ink.opacity(0.08), radius: 12, x: 0, y: -4)
        )
        .overlay(alignment: .top) {
            Rectangle()
                .fill(theme.line)
                .frame(height: 1)
        }
    }

    private var createButton: some View {
        Button {
            router.openCreate()
        } label: {
            ZStack {
                Circle()
                    .fill(theme.accent)
                    .frame(width: 52, height: 52)
                    .shadow(color: theme.accent.opacity(0.35), radius: 8, y: 3)
                Image(systemName: "plus")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.white)
            }
        }
        .frame(maxWidth: .infinity)
        .offset(y: -8)
        .accessibilityLabel("Create")
    }

    private func tabButton(tab: AppTab, icon: String, label: String) -> some View {
        let isActive = router.selectedTab == tab && tab != .create

        return Button {
            if router.selectedTab == tab {
                // Pop to root if already on this tab
                switch tab {
                case .home:     router.homePath = []
                case .discover: router.discoverPath = []
                case .calendar: router.calendarPath = []
                case .profile:  router.profilePath = []
                case .create:   break
                }
            } else {
                router.selectedTab = tab
            }
        } label: {
            VStack(spacing: 4) {
                Image(systemName: isActive ? icon + ".fill" : icon)
                    .font(.system(size: 22))
                    .foregroundStyle(isActive ? theme.sec : theme.mute)
                Text(label)
                    .font(.figtreeBody(10))
                    .foregroundStyle(isActive ? theme.sec : theme.mute)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}

// FigtreeLogoView is defined in Views/Components/FigtreeLogo.swift
