import SwiftUI
import Observation

enum UserRole: String, CaseIterable, Codable {
    case member
    case practitioner
    case host

    var displayName: String {
        switch self {
        case .member:       return "Member"
        case .practitioner: return "Practitioner"
        case .host:         return "Host"
        }
    }
}

@Observable final class AppState {
    // Onboarding
    var isOnboarded: Bool = false {
        didSet { UserDefaults.standard.set(isOnboarded, forKey: "isOnboarded") }
    }

    // Role
    var currentRole: UserRole = .member

    // Location
    var homeNeighborhood: String = "Bondi"
    var radiusKm: Double = 5.0
    var interests: Set<String> = []

    // Theme (persisted)
    var paletteID: PaletteID = .sand {
        didSet { UserDefaults.standard.set(paletteID.rawValue, forKey: "paletteID") }
    }
    var isDarkMode: Bool = false {
        didSet { UserDefaults.standard.set(isDarkMode, forKey: "isDarkMode") }
    }
    var density: Density = .comfy {
        didSet { UserDefaults.standard.set(density.rawValue, forKey: "density") }
    }
    var cornerRadius: CGFloat = 22 {
        didSet { UserDefaults.standard.set(Double(cornerRadius), forKey: "cornerRadius") }
    }
    var fontPairID: FontPairID = .manrope {
        didSet { UserDefaults.standard.set(fontPairID.rawValue, forKey: "fontPairID") }
    }

    // Toast
    var toastMessage: String? = nil

    init() {
        isOnboarded = UserDefaults.standard.bool(forKey: "isOnboarded")
        if let raw = UserDefaults.standard.string(forKey: "paletteID"), let p = PaletteID(rawValue: raw) {
            paletteID = p
        }
        isDarkMode = UserDefaults.standard.bool(forKey: "isDarkMode")
        if let raw = UserDefaults.standard.string(forKey: "density"), let d = Density(rawValue: raw) {
            density = d
        }
        let r = UserDefaults.standard.double(forKey: "cornerRadius")
        if r > 0 { cornerRadius = r }
        if let raw = UserDefaults.standard.string(forKey: "fontPairID"), let f = FontPairID(rawValue: raw) {
            fontPairID = f
        }
    }

    var resolvedTheme: ThemeTokens {
        ThemeTokens.resolve(palette: paletteID, dark: isDarkMode)
    }

    var resolvedLayout: LayoutConfig {
        LayoutConfig(density: density, cornerRadius: cornerRadius, fontPair: fontPairID)
    }

    func showToast(_ message: String) {
        toastMessage = message
        Task { @MainActor in
            try? await Task.sleep(for: .seconds(3.5))
            toastMessage = nil
        }
    }
}
