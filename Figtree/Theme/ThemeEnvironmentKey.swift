import SwiftUI

// MARK: - Theme environment key
private struct ThemeKey: EnvironmentKey {
    static let defaultValue = ThemeTokens.sandLight
}

extension EnvironmentValues {
    var theme: ThemeTokens {
        get { self[ThemeKey.self] }
        set { self[ThemeKey.self] = newValue }
    }
}

// MARK: - Layout config environment key
private struct LayoutKey: EnvironmentKey {
    static let defaultValue = LayoutConfig()
}

extension EnvironmentValues {
    var layout: LayoutConfig {
        get { self[LayoutKey.self] }
        set { self[LayoutKey.self] = newValue }
    }
}
