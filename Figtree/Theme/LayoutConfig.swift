import CoreGraphics

enum Density: String, CaseIterable, Codable {
    case comfy
    case compact

    var verticalPad: CGFloat  { self == .comfy ? 16 : 12 }
    var cardPad: CGFloat      { self == .comfy ? 16 : 12 }
    var rowSpacing: CGFloat   { self == .comfy ? 12 : 8 }
    var sectionSpacing: CGFloat { self == .comfy ? 28 : 20 }
}

struct LayoutConfig {
    var density: Density = .comfy
    var cornerRadius: CGFloat = 22
    var fontPair: FontPairID = .manrope

    var cardPadding: CGFloat     { density.cardPad }
    var imagePlaceholderHeight: CGFloat { density == .comfy ? 180 : 150 }
    var rowSpacing: CGFloat      { density.rowSpacing }
    var sectionSpacing: CGFloat  { density.sectionSpacing }
}
