import SwiftUI

// Green circle with white trunk + branch paths — exact translation of the HTML SVG
struct FigtreeLogoShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height

        // Left outer branch: M50 60 Q30 60 22 38
        p.move(to:    CGPoint(x: w * 0.50, y: h * 0.60))
        p.addQuadCurve(to: CGPoint(x: w * 0.22, y: h * 0.38),
                       control: CGPoint(x: w * 0.30, y: h * 0.60))

        // Right outer branch: M50 60 Q70 60 78 38
        p.move(to:    CGPoint(x: w * 0.50, y: h * 0.60))
        p.addQuadCurve(to: CGPoint(x: w * 0.78, y: h * 0.38),
                       control: CGPoint(x: w * 0.70, y: h * 0.60))

        // Left inner branch: M50 50 Q38 50 33 35
        p.move(to:    CGPoint(x: w * 0.50, y: h * 0.50))
        p.addQuadCurve(to: CGPoint(x: w * 0.33, y: h * 0.35),
                       control: CGPoint(x: w * 0.38, y: h * 0.50))

        // Right inner branch: M50 50 Q62 50 67 35
        p.move(to:    CGPoint(x: w * 0.50, y: h * 0.50))
        p.addQuadCurve(to: CGPoint(x: w * 0.67, y: h * 0.35),
                       control: CGPoint(x: w * 0.62, y: h * 0.50))

        return p
    }
}

struct FigtreeLogoView: View {
    var size: CGFloat = 32
    var circleColor: Color = Color(hex: "2F5C46")
    var inkColor: Color = Color(hex: "FBF7F0")

    var body: some View {
        ZStack {
            Circle()
                .fill(circleColor)

            // Trunk: rect x=47.5 y=20 width=5 height=60 (100×100 viewBox)
            RoundedRectangle(cornerRadius: 1)
                .fill(inkColor)
                .frame(width: size * 0.05, height: size * 0.60)
                .offset(y: size * 0.02)

            FigtreeLogoShape()
                .stroke(inkColor, style: StrokeStyle(
                    lineWidth: size * 0.05,
                    lineCap: .round
                ))
        }
        .frame(width: size, height: size)
    }
}

#Preview {
    HStack(spacing: 16) {
        FigtreeLogoView(size: 24)
        FigtreeLogoView(size: 32)
        FigtreeLogoView(size: 48)
        FigtreeLogoView(size: 64)
    }
    .padding()
    .background(Color(hex: "F1EADD"))
}
