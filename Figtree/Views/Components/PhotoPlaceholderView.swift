import SwiftUI

// Diagonal 45° stripe placeholder — matches the HTML design system
struct PhotoPlaceholderView<Badge: View>: View {
    var icon: String = "photo"           // SF Symbol
    var label: String? = nil
    var tint: Color
    var ink: Color
    var height: CGFloat = 180
    var radius: CGFloat = 16
    @ViewBuilder var badge: Badge

    var body: some View {
        ZStack {
            StripedBackground(tint: tint)

            VStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 36, weight: .light))
                if let label {
                    Text(label.uppercased())
                        .font(.system(size: 11, design: .monospaced))
                        .tracking(0.6)
                }
            }
            .foregroundStyle(ink.opacity(0.65))

            badge
        }
        .frame(maxWidth: .infinity)
        .frame(height: height)
        .clipShape(RoundedRectangle(cornerRadius: radius))
    }
}

// Convenience init without badge
extension PhotoPlaceholderView where Badge == EmptyView {
    init(icon: String = "photo", label: String? = nil, tint: Color, ink: Color,
         height: CGFloat = 180, radius: CGFloat = 16) {
        self.icon = icon
        self.label = label
        self.tint = tint
        self.ink = ink
        self.height = height
        self.radius = radius
        self.badge = EmptyView()
    }
}

private struct StripedBackground: View {
    let tint: Color

    var body: some View {
        Canvas { context, size in
            context.fill(
                Path(CGRect(origin: .zero, size: size)),
                with: .color(tint)
            )
            let stripe: CGFloat = 14
            var x: CGFloat = -size.height
            while x < size.width + size.height {
                var path = Path()
                path.move(to: CGPoint(x: x, y: 0))
                path.addLine(to: CGPoint(x: x + stripe, y: 0))
                path.addLine(to: CGPoint(x: x + stripe + size.height, y: size.height))
                path.addLine(to: CGPoint(x: x + size.height, y: size.height))
                path.closeSubpath()
                context.fill(path, with: .color(tint.opacity(0.78)))
                x += stripe * 2
            }
        }
    }
}
