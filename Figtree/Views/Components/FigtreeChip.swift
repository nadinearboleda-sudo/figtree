import SwiftUI

enum ChipTone { case accent, `default` }

struct FigtreeChip: View {
    let text: String
    var active: Bool = false
    var tone: ChipTone = .default
    var dense: Bool = false
    let action: () -> Void
    @Environment(\.theme) private var theme

    private var bg: Color {
        guard active else { return .clear }
        return tone == .accent ? theme.accent : theme.ink
    }

    private var fg: Color {
        guard active else { return theme.ink }
        return Color(hex: "FBF7F0")
    }

    private var borderColor: Color {
        active ? bg : theme.line
    }

    var body: some View {
        Button(action: action) {
            Text(text)
                .font(.figtreeBody(dense ? 13 : 14).weight(.medium))
                .foregroundStyle(fg)
                .padding(.horizontal, dense ? 12 : 14)
                .padding(.vertical, dense ? 6 : 8)
                .background(bg)
                .clipShape(Capsule())
                .overlay(Capsule().strokeBorder(borderColor, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}
