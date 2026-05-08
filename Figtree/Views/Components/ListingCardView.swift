import SwiftUI

// View-level DTO — replaced with real model bindings in Phase 4
struct ListingItem: Identifiable {
    let id: String
    let kind: Kind
    let title: String
    let sfIcon: String
    let tint: Color
    let ink: Color
    let teacherName: String?
    let durationMinutes: Int?
    let capacityLabel: String?
    let price: Int?
    let rate: Int?
    let rateUnit: String?
    let rating: Double
    let neighborhood: String
    let distanceKm: Double
    let nextDateLabel: String?

    enum Kind { case figtreeClass, space }
}

struct ListingCardView: View {
    let item: ListingItem
    var isFavorited: Bool = false
    var onTap: (() -> Void)? = nil
    var onFavorite: (() -> Void)? = nil
    @Environment(\.theme) private var theme
    @Environment(\.layout) private var layout

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Photo placeholder with badge overlays
            PhotoPlaceholderView(
                icon: item.sfIcon,
                label: item.title.lowercased(),
                tint: item.tint,
                ink: item.ink,
                height: layout.imagePlaceholderHeight,
                radius: max(layout.cornerRadius - 6, 8)
            ) {
                // Fav button (top right)
                Button(action: { onFavorite?() }) {
                    Image(systemName: isFavorited ? "heart.fill" : "heart")
                        .font(.system(size: 18))
                        .foregroundStyle(isFavorited ? theme.accent : theme.ink)
                        .frame(width: 36, height: 36)
                        .background(theme.surface)
                        .clipShape(Circle())
                        .overlay(Circle().strokeBorder(theme.line, lineWidth: 1))
                }
                .buttonStyle(.plain)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                .padding(12)

                // Date/type badge (top left)
                VStack {
                    HStack {
                        if item.kind == .space {
                            FigtreeTag(text: "Space", tone: .accent, size: .sm)
                        } else if let date = item.nextDateLabel {
                            FigtreeTag(text: date, tone: .sec, size: .sm)
                        }
                        Spacer()
                    }
                    Spacer()
                }
                .padding(12)
            }

            // Title + price row
            HStack(alignment: .top, spacing: 10) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(item.title)
                        .font(.figtreeDisplay(17, fontPair: layout.fontPair).weight(.semibold))
                        .foregroundStyle(theme.ink)
                        .tracking(-0.2)
                        .lineLimit(2)

                    Text(metaLine)
                        .font(.figtreeBody(13))
                        .foregroundStyle(theme.mute)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                VStack(alignment: .trailing, spacing: 2) {
                    Text(priceText)
                        .font(.figtreeBody(16).weight(.bold))
                        .foregroundStyle(theme.ink)
                    HStack(spacing: 3) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 11))
                        Text(String(format: "%.1f", item.rating))
                            .font(.figtreeBody(12))
                    }
                    .foregroundStyle(theme.mute)
                }
            }

            LocChipView(label: "\(item.neighborhood) · \(String(format: "%.1f", item.distanceKm))km")
        }
        .padding(layout.cardPadding)
        .background(theme.surface)
        .clipShape(RoundedRectangle(cornerRadius: layout.cornerRadius))
        .overlay(
            RoundedRectangle(cornerRadius: layout.cornerRadius)
                .strokeBorder(theme.line, lineWidth: 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: layout.cornerRadius))
        .onTapGesture { onTap?() }
    }

    private var metaLine: String {
        var parts: [String] = []
        if let name = item.teacherName, item.kind == .figtreeClass { parts.append(name) }
        if let mins = item.durationMinutes { parts.append("\(mins)min") }
        else if let cap = item.capacityLabel { parts.append("Up to \(cap)") }
        return parts.joined(separator: " · ")
    }

    private var priceText: String {
        if item.kind == .space, let rate = item.rate, let unit = item.rateUnit {
            return "$\(rate)/\(unit)"
        } else if let price = item.price {
            return "$\(price)"
        }
        return ""
    }
}
