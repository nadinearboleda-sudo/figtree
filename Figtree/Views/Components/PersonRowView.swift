import SwiftUI

struct PersonRowView<RightContent: View>: View {
    let name: String
    var tagline: String? = nil
    var avatarTint: Color = Color(hex: "E1E5C9")
    var avatarInk: Color  = Color(hex: "2E371A")
    var avatarSize: CGFloat = 40
    @ViewBuilder var right: RightContent
    @Environment(\.theme) private var theme

    var body: some View {
        HStack(spacing: 10) {
            AvatarView(name: name, size: avatarSize, tint: avatarTint, ink: avatarInk)

            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.figtreeBody(14).weight(.semibold))
                    .foregroundStyle(theme.ink)
                    .lineLimit(1)
                if let tagline {
                    Text(tagline)
                        .font(.figtreeBody(12))
                        .foregroundStyle(theme.mute)
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            right
        }
    }
}

// Convenience init without right content
extension PersonRowView where RightContent == EmptyView {
    init(name: String, tagline: String? = nil,
         avatarTint: Color = Color(hex: "E1E5C9"),
         avatarInk: Color  = Color(hex: "2E371A"),
         avatarSize: CGFloat = 40) {
        self.name = name
        self.tagline = tagline
        self.avatarTint = avatarTint
        self.avatarInk = avatarInk
        self.avatarSize = avatarSize
        self.right = EmptyView()
    }
}
