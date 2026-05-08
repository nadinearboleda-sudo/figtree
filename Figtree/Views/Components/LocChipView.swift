import SwiftUI

struct LocChipView: View {
    let label: String
    @Environment(\.theme) private var theme

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "mappin")
                .font(.system(size: 11, weight: .semibold))
            Text(label)
                .font(.figtreeBody(12))
        }
        .foregroundStyle(theme.mute)
        .padding(.horizontal, 10)
        .padding(.vertical, 4)
        .background(theme.surface2)
        .clipShape(Capsule())
        .overlay(Capsule().strokeBorder(theme.line, lineWidth: 1))
    }
}
