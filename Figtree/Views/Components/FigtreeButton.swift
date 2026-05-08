import SwiftUI

enum ButtonVariant { case primary, sec, soft, ghost, inkline }
enum ButtonSize    { case sm, md, lg }

struct FigtreeButton: View {
    let title: String
    var variant: ButtonVariant = .primary
    var size: ButtonSize = .md
    var icon: String? = nil         // SF Symbol name
    var fullWidth: Bool = false
    let action: () -> Void
    @Environment(\.theme) private var theme

    private var bg: Color {
        switch variant {
        case .primary: return theme.accent
        case .sec:     return theme.sec
        case .soft:    return theme.accentSoft
        case .ghost:   return .clear
        case .inkline: return theme.surface
        }
    }

    private var fg: Color {
        switch variant {
        case .primary: return Color(hex: "FBF7F0")
        case .sec:     return Color(hex: "FBF7F0")
        case .soft:    return theme.accentInk
        case .ghost:   return theme.ink
        case .inkline: return theme.ink
        }
    }

    private var borderColor: Color {
        switch variant {
        case .primary, .sec, .soft: return .clear
        case .ghost, .inkline:      return theme.line
        }
    }

    private var hPad: CGFloat { size == .sm ? 14 : size == .lg ? 22 : 18 }
    private var vPad: CGFloat { size == .sm ? 8  : size == .lg ? 14 : 11 }
    private var fontSize: CGFloat { size == .sm ? 13 : size == .lg ? 16 : 14 }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: fontSize + 2))
                }
                Text(title)
                    .font(.figtreeBody(fontSize).weight(.semibold))
            }
            .foregroundStyle(fg)
            .padding(.horizontal, hPad)
            .padding(.vertical, vPad)
            .frame(maxWidth: fullWidth ? .infinity : nil)
            .background(bg)
            .clipShape(Capsule())
            .overlay(Capsule().strokeBorder(borderColor, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}
