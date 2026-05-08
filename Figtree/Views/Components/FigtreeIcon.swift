import SwiftUI

enum FigtreeIconName: String {
    case home, discover, create, calendar, profile
    case search, bell, heart, chat, share
    case pin, star, chevron, chevronLeft, chevronDown
    case close, check, filter, list, map, sliders
    case leaf, sparkles, yoga, breath, sound, space
    case image, clock, money, settings, swap, send, edit
    case moon, sun, arrow, palette, grid, card
    case appleWallet, info, book, inbox, camera, tag

    var systemName: String {
        switch self {
        case .home:         return "house"
        case .discover:     return "safari"
        case .create:       return "plus.circle"
        case .calendar:     return "calendar"
        case .profile:      return "person"
        case .search:       return "magnifyingglass"
        case .bell:         return "bell"
        case .heart:        return "heart"
        case .chat:         return "bubble.left"
        case .share:        return "square.and.arrow.up"
        case .pin:          return "mappin"
        case .star:         return "star.fill"
        case .chevron:      return "chevron.right"
        case .chevronLeft:  return "chevron.left"
        case .chevronDown:  return "chevron.down"
        case .close:        return "xmark"
        case .check:        return "checkmark"
        case .filter:       return "line.3.horizontal.decrease"
        case .list:         return "list.bullet"
        case .map:          return "map"
        case .sliders:      return "slider.horizontal.3"
        case .leaf:         return "leaf"
        case .sparkles:     return "sparkles"
        case .yoga:         return "figure.yoga"
        case .breath:       return "wind"
        case .sound:        return "speaker.wave.2"
        case .space:        return "building.2"
        case .image:        return "photo"
        case .clock:        return "clock"
        case .money:        return "dollarsign.circle"
        case .settings:     return "gearshape"
        case .swap:         return "arrow.left.arrow.right"
        case .send:         return "paperplane"
        case .edit:         return "pencil"
        case .moon:         return "moon"
        case .sun:          return "sun.max"
        case .arrow:        return "arrow.right"
        case .palette:      return "paintpalette"
        case .grid:         return "square.grid.2x2"
        case .card:         return "creditcard"
        case .appleWallet:  return "creditcard.fill"
        case .info:         return "info.circle"
        case .book:         return "book"
        case .inbox:        return "tray"
        case .camera:       return "camera"
        case .tag:          return "tag"
        }
    }
}

struct FigtreeIcon: View {
    let name: FigtreeIconName
    var size: CGFloat = 22
    var weight: Font.Weight = .regular

    var body: some View {
        Image(systemName: name.systemName)
            .font(.system(size: size, weight: weight))
    }
}
