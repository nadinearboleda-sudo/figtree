import SwiftUI

enum ScreenHeaderKind {
    case wordmark
    case title(String, subtitle: String? = nil)
}

struct ScreenHeaderView: View {
    let kind: ScreenHeaderKind
    var onBack: (() -> Void)? = nil
    var rightIcon: String? = nil
    var onRight: (() -> Void)? = nil
    var inboxBadge: Bool = false
    @Environment(AppState.self) private var appState
    @Environment(AppRouter.self) private var router
    @Environment(\.theme) private var theme
    @Environment(\.layout) private var layout

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top, spacing: 12) {
                // Left / main content
                VStack(alignment: .leading, spacing: 4) {
                    switch kind {
                    case .wordmark:
                        wordmarkContent
                    case .title(let title, let sub):
                        titleContent(title: title, subtitle: sub)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                // Right actions
                if case .wordmark = kind {
                    HStack(spacing: 8) {
                        RoundIconButton(systemName: "magnifyingglass", theme: theme)
                        RoundIconButton(systemName: "bell", theme: theme, badge: inboxBadge) {
                            router.openInbox()
                        }
                    }
                } else if let icon = rightIcon {
                    Button(action: { onRight?() }) {
                        Image(systemName: icon)
                            .font(.system(size: 22))
                            .foregroundStyle(theme.ink)
                            .padding(8)
                    }
                }
            }
            .padding(.top, 54)
            .padding(.bottom, 12)
            .padding(.horizontal, 20)

            Divider()
                .background(theme.line)
        }
        .background(theme.bg)
    }

    private var wordmarkContent: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("figtree")
                .font(.figtreeDisplay(32, fontPair: layout.fontPair).weight(.semibold))
                .foregroundStyle(theme.sec)
                .tracking(-1.2)

            HStack(spacing: 3) {
                Image(systemName: "mappin")
                    .font(.system(size: 11, weight: .semibold))
                Text("\(appState.homeNeighborhood) · within \(Int(appState.radiusKm))km")
                    .font(.figtreeBody(13))
            }
            .foregroundStyle(theme.mute)
        }
    }

    private func titleContent(title: String, subtitle: String?) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            if onBack != nil {
                Button(action: { onBack?() }) {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 14, weight: .medium))
                        Text("Back")
                            .font(.figtreeBody(14))
                    }
                    .foregroundStyle(theme.ink)
                }
                .buttonStyle(.plain)
                .padding(.bottom, 2)
            }

            Text(title)
                .font(.figtreeDisplay(28, fontPair: layout.fontPair).weight(.semibold))
                .foregroundStyle(theme.ink)
                .tracking(-0.6)
                .lineLimit(1)
                .minimumScaleFactor(0.8)

            if let subtitle {
                Text(subtitle)
                    .font(.figtreeBody(13))
                    .foregroundStyle(theme.mute)
            }
        }
    }
}

private struct RoundIconButton: View {
    let systemName: String
    let theme: ThemeTokens
    var badge: Bool = false
    var action: (() -> Void)? = nil

    var body: some View {
        Button(action: { action?() }) {
            ZStack(alignment: .topTrailing) {
                Image(systemName: systemName)
                    .font(.system(size: 20))
                    .foregroundStyle(theme.ink)
                    .frame(width: 40, height: 40)
                    .background(theme.surface)
                    .clipShape(Circle())
                    .overlay(Circle().strokeBorder(theme.line, lineWidth: 1))

                if badge {
                    Circle()
                        .fill(Color(hex: "B85A3C"))
                        .frame(width: 8, height: 8)
                        .offset(x: 2, y: -2)
                }
            }
        }
        .buttonStyle(.plain)
    }
}
