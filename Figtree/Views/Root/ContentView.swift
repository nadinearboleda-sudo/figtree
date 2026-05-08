import SwiftUI

struct ContentView: View {
    @Environment(AppState.self) private var appState
    @Environment(AppRouter.self) private var router
    @Environment(\.theme) private var theme
    @Environment(\.layout) private var layout

    var body: some View {
        ZStack(alignment: .bottom) {
            // Tab content
            if appState.isOnboarded {
                TabView(selection: Binding(
                    get: { router.selectedTab },
                    set: { router.selectedTab = $0 }
                )) {
                    // Home
                    NavigationStack(path: Binding(
                        get: { router.homePath },
                        set: { router.homePath = $0 }
                    )) {
                        placeholderScreen("Home Feed")
                            .navigationDestination(for: HomeRoute.self) { route in
                                homeDestination(route)
                            }
                    }
                    .tag(AppTab.home)

                    // Discover
                    NavigationStack(path: Binding(
                        get: { router.discoverPath },
                        set: { router.discoverPath = $0 }
                    )) {
                        placeholderScreen("Discover")
                            .navigationDestination(for: DiscoverRoute.self) { route in
                                discoverDestination(route)
                            }
                    }
                    .tag(AppTab.discover)

                    // Create (handled as fullScreenCover — this tab is never shown)
                    Color.clear.tag(AppTab.create)

                    // Calendar
                    NavigationStack(path: Binding(
                        get: { router.calendarPath },
                        set: { router.calendarPath = $0 }
                    )) {
                        placeholderScreen("Calendar")
                            .navigationDestination(for: CalendarRoute.self) { route in
                                calendarDestination(route)
                            }
                    }
                    .tag(AppTab.calendar)

                    // Profile
                    NavigationStack(path: Binding(
                        get: { router.profilePath },
                        set: { router.profilePath = $0 }
                    )) {
                        placeholderScreen("Profile")
                            .navigationDestination(for: ProfileRoute.self) { route in
                                profileDestination(route)
                            }
                    }
                    .tag(AppTab.profile)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))

                // Custom tab bar overlay
                TabBarView()
            } else {
                placeholderScreen("Onboarding")
            }

            // Toast overlay
            if let msg = appState.toastMessage {
                ToastOverlay(message: msg)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .zIndex(100)
            }
        }
        .background(theme.bg)
        .animation(.spring(duration: 0.3), value: appState.toastMessage)
        // Full-screen flows (Booking, Hire, Create)
        .fullScreenCover(item: Binding(
            get: { router.fullScreenRoute },
            set: { router.fullScreenRoute = $0 }
        )) { route in
            fullScreenDestination(route)
        }
    }

    // MARK: - Placeholder screens (replaced in later phases)
    @ViewBuilder
    private func placeholderScreen(_ title: String) -> some View {
        ZStack {
            theme.bg.ignoresSafeArea()
            VStack(spacing: 12) {
                FigtreeLogoView(size: 48)
                Text(title)
                    .font(.figtreeBody(17))
                    .foregroundStyle(theme.ink)
            }
        }
        .navigationBarHidden(true)
    }

    // MARK: - Navigation destinations
    @ViewBuilder
    private func homeDestination(_ route: HomeRoute) -> some View {
        switch route {
        case .classDetail(let id):  placeholderScreen("Class \(id)")
        case .spaceDetail(let id):  placeholderScreen("Space \(id)")
        case .practitioner(let id): placeholderScreen("Practitioner \(id)")
        }
    }

    @ViewBuilder
    private func discoverDestination(_ route: DiscoverRoute) -> some View {
        switch route {
        case .classDetail(let id):  placeholderScreen("Class \(id)")
        case .spaceDetail(let id):  placeholderScreen("Space \(id)")
        }
    }

    @ViewBuilder
    private func calendarDestination(_ route: CalendarRoute) -> some View {
        switch route {
        case .classDetail(let id): placeholderScreen("Class \(id)")
        }
    }

    @ViewBuilder
    private func profileDestination(_ route: ProfileRoute) -> some View {
        switch route {
        case .classDetail(let id): placeholderScreen("Class \(id)")
        case .spaceDetail(let id): placeholderScreen("Space \(id)")
        }
    }

    @ViewBuilder
    private func fullScreenDestination(_ route: FullScreenRoute) -> some View {
        switch route {
        case .booking(let cid, _):
            placeholderScreen("Booking \(cid)")
                .environment(appState)
                .environment(router)
                .environment(\.theme, theme)
                .environment(\.layout, layout)
        case .hire(let sid, _, _):
            placeholderScreen("Hire \(sid)")
                .environment(appState)
                .environment(router)
                .environment(\.theme, theme)
                .environment(\.layout, layout)
        case .create:
            placeholderScreen("Create")
                .environment(appState)
                .environment(router)
                .environment(\.theme, theme)
                .environment(\.layout, layout)
        case .inbox:
            NavigationStack(path: Binding(
                get: { router.inboxPath },
                set: { router.inboxPath = $0 }
            )) {
                placeholderScreen("Inbox")
                    .navigationDestination(for: InboxRoute.self) { route in
                        switch route {
                        case .thread(let id): placeholderScreen("Thread \(id)")
                        }
                    }
            }
            .environment(appState)
            .environment(router)
            .environment(\.theme, theme)
            .environment(\.layout, layout)
        }
    }
}

// MARK: - Minimal toast overlay (real component in Phase 2)
private struct ToastOverlay: View {
    let message: String
    @Environment(\.theme) private var theme

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(theme.sec)
            Text(message)
                .font(.figtreeBody(14))
        }
        .foregroundStyle(Color(hex: "F4EFE3"))
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(Color(hex: "1F1B16"))
        .clipShape(Capsule())
        .padding(.bottom, 100)
        .padding(.horizontal, 24)
    }
}
