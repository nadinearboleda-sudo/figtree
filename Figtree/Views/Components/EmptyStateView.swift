import SwiftUI

struct EmptyStateView: View {
    let icon: String       // SF Symbol
    let title: String
    let body: String
    var ctaLabel: String? = nil
    var onCta: (() -> Void)? = nil
    @Environment(\.theme) private var theme
    @Environment(\.layout) private var layout

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle()
                    .fill(theme.tertSoft)
                    .frame(width: 64, height: 64)
                Image(systemName: icon)
                    .font(.system(size: 28))
                    .foregroundStyle(theme.tertInk)
            }
            .padding(.bottom, 16)

            Text(title)
                .font(.figtreeDisplay(19, fontPair: layout.fontPair).weight(.semibold))
                .foregroundStyle(theme.ink)
                .multilineTextAlignment(.center)
                .padding(.bottom, 6)

            Text(body)
                .font(.figtreeBody(14))
                .foregroundStyle(theme.mute)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .frame(maxWidth: 280)
                .padding(.bottom, ctaLabel != nil ? 18 : 0)

            if let label = ctaLabel {
                FigtreeButton(title: label, variant: .primary, action: { onCta?() })
            }
        }
        .padding(40)
        .frame(maxWidth: .infinity)
    }
}
