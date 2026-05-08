import SwiftUI

extension View {
    func figtreeCard(theme: ThemeTokens, layout: LayoutConfig) -> some View {
        self
            .background(theme.surface)
            .clipShape(RoundedRectangle(cornerRadius: layout.cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: layout.cornerRadius)
                    .strokeBorder(theme.line, lineWidth: 1)
            )
    }

    func stickyBottomCTA<C: View>(@ViewBuilder content: () -> C) -> some View {
        self.safeAreaInset(edge: .bottom, spacing: 0) {
            content()
        }
    }
}
