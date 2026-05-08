import SwiftUI

enum AvatarShape { case circle, square }

struct AvatarView: View {
    let name: String
    var size: CGFloat = 40
    var tint: Color = Color(hex: "E1E5C9")
    var ink: Color = Color(hex: "2E371A")
    var shape: AvatarShape = .circle

    private var initials: String {
        name.split(separator: " ")
            .prefix(2)
            .compactMap { $0.first.map(String.init) }
            .joined()
            .uppercased()
    }

    var body: some View {
        Text(initials)
            .font(.system(size: size * 0.36, weight: .semibold))
            .foregroundStyle(ink)
            .frame(width: size, height: size)
            .background(tint)
            .clipShape(clipShape)
    }

    @ViewBuilder
    private var clipShape: some Shape {
        switch shape {
        case .circle: AnyShape(Circle())
        case .square: AnyShape(RoundedRectangle(cornerRadius: size * 0.28))
        }
    }
}

#Preview {
    HStack(spacing: 12) {
        AvatarView(name: "Sarah Kim", size: 40)
        AvatarView(name: "Tom Olsen", size: 40, tint: Color(hex: "F4DDD0"), ink: Color(hex: "5C2613"))
        AvatarView(name: "Maya Joshi", size: 48, shape: .square)
    }
    .padding()
    .background(Color(hex: "F1EADD"))
}
