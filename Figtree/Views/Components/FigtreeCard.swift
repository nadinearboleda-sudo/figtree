import SwiftUI

struct FigtreeCard<Content: View>: View {
    @ViewBuilder let content: Content
    var overridePadding: CGFloat? = nil
    var overrideTone: Color? = nil
    var onTap: (() -> Void)? = nil
    @Environment(\.theme) private var theme
    @Environment(\.layout) private var layout

    private var padding: CGFloat { overridePadding ?? layout.cardPadding }
    private var bg: Color { overrideTone ?? theme.surface }

    var body: some View {
        content
            .padding(padding)
            .background(bg)
            .clipShape(RoundedRectangle(cornerRadius: layout.cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: layout.cornerRadius)
                    .strokeBorder(theme.line, lineWidth: 1)
            )
            .contentShape(RoundedRectangle(cornerRadius: layout.cornerRadius))
            .onTapGesture { onTap?() }
    }
}
