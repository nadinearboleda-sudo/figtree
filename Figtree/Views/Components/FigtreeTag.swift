import SwiftUI

enum TagTone { case accent, sec, tert, neutral }
enum TagSize { case sm, md }

struct FigtreeTag: View {
    let text: String
    var tone: TagTone = .neutral
    var size: TagSize = .md
    @Environment(\.theme) private var theme

    private var bg: Color {
        switch tone {
        case .accent:  return theme.accentSoft
        case .sec:     return theme.secSoft
        case .tert:    return theme.tertSoft
        case .neutral: return theme.line
        }
    }

    private var fg: Color {
        switch tone {
        case .accent:  return theme.accentInk
        case .sec:     return theme.secInk
        case .tert:    return theme.tertInk
        case .neutral: return theme.ink
        }
    }

    private var hPad: CGFloat { size == .sm ? 8 : 10 }
    private var vPad: CGFloat { size == .sm ? 3 : 5 }
    private var fontSize: CGFloat { size == .sm ? 11 : 12 }

    var body: some View {
        Text(text)
            .font(.figtreeBody(fontSize).weight(.semibold))
            .foregroundStyle(fg)
            .padding(.horizontal, hPad)
            .padding(.vertical, vPad)
            .background(bg)
            .clipShape(Capsule())
    }
}
