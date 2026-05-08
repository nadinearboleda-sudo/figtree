import Foundation

enum PaletteID: String, CaseIterable, Codable {
    case sand
    case olive
    case clay
    case stone

    var displayName: String {
        switch self {
        case .sand:  return "Sand & terracotta"
        case .olive: return "Olive forward"
        case .clay:  return "Clay & forest"
        case .stone: return "Stone & rust"
        }
    }
}
