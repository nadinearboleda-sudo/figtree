import SwiftUI

enum FontPairID: String, CaseIterable, Codable {
    case manrope
    case lora
    case schibsted

    var displayName: String {
        switch self {
        case .manrope:   return "Manrope"
        case .lora:      return "Lora + Manrope"
        case .schibsted:  return "Schibsted Grotesk"
        }
    }

    var displayFont: String {
        switch self {
        case .manrope:   return "Manrope"
        case .lora:      return "Lora"
        case .schibsted:  return "SchibstedGrotesk"
        }
    }

    var bodyFont: String {
        switch self {
        case .manrope:   return "Manrope"
        case .lora:      return "Manrope"
        case .schibsted:  return "SchibstedGrotesk"
        }
    }
}

extension Font {
    static func figtreeDisplay(_ size: CGFloat, fontPair: FontPairID = .manrope) -> Font {
        .custom(fontPair.displayFont, size: size)
    }

    static func figtreeBody(_ size: CGFloat, fontPair: FontPairID = .manrope) -> Font {
        .custom(fontPair.bodyFont, size: size)
    }
}
