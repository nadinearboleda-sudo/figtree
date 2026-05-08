import SwiftUI

struct ThemeTokens {
    let bg: Color
    let surface: Color
    let surface2: Color
    let ink: Color
    let mute: Color
    let line: Color
    let accent: Color
    let accentSoft: Color
    let accentInk: Color
    let sec: Color
    let secSoft: Color
    let secInk: Color
    let tertSoft: Color
    let tertInk: Color
}

// MARK: - All 8 static constants (exact hex from theme.jsx)
extension ThemeTokens {

    // Sand palette
    static let sandLight = ThemeTokens(
        bg:         Color(hex: "F1EADD"),
        surface:    Color(hex: "FBF7F0"),
        surface2:   Color(hex: "F5EEDF"),
        ink:        Color(hex: "1F1B16"),
        mute:       Color(hex: "6E665B"),
        line:       Color(hex: "E4DCCD"),
        accent:     Color(hex: "B85A3C"),
        accentSoft: Color(hex: "F4DDD0"),
        accentInk:  Color(hex: "5C2613"),
        sec:        Color(hex: "6B7B4A"),
        secSoft:    Color(hex: "E1E5C9"),
        secInk:     Color(hex: "2E371A"),
        tertSoft:   Color(hex: "E8DBC2"),
        tertInk:    Color(hex: "5A4A2E")
    )

    static let sandDark = ThemeTokens(
        bg:         Color(hex: "171411"),
        surface:    Color(hex: "22201C"),
        surface2:   Color(hex: "1C1A16"),
        ink:        Color(hex: "F4EFE3"),
        mute:       Color(hex: "A39884"),
        line:       Color(hex: "2F2C26"),
        accent:     Color(hex: "D88060"),
        accentSoft: Color(hex: "3A2418"),
        accentInk:  Color(hex: "F4DDD0"),
        sec:        Color(hex: "A4B07A"),
        secSoft:    Color(hex: "2C3320"),
        secInk:     Color(hex: "D6DDB6"),
        tertSoft:   Color(hex: "2E2A21"),
        tertInk:    Color(hex: "D9C99B")
    )

    // Olive palette
    static let oliveLight = ThemeTokens(
        bg:         Color(hex: "EFEEDD"),
        surface:    Color(hex: "F8F8EC"),
        surface2:   Color(hex: "EAE9D2"),
        ink:        Color(hex: "1B1F12"),
        mute:       Color(hex: "5F6450"),
        line:       Color(hex: "DDDCC0"),
        accent:     Color(hex: "5A6D38"),
        accentSoft: Color(hex: "D9E0BB"),
        accentInk:  Color(hex: "283414"),
        sec:        Color(hex: "A8523A"),
        secSoft:    Color(hex: "F0D6CB"),
        secInk:     Color(hex: "4D1F12"),
        tertSoft:   Color(hex: "E4DEC2"),
        tertInk:    Color(hex: "544B2A")
    )

    static let oliveDark = ThemeTokens(
        bg:         Color(hex: "15170E"),
        surface:    Color(hex: "1F2117"),
        surface2:   Color(hex: "191B12"),
        ink:        Color(hex: "EFF1DE"),
        mute:       Color(hex: "9AA083"),
        line:       Color(hex: "2A2D1E"),
        accent:     Color(hex: "A4B07A"),
        accentSoft: Color(hex: "252918"),
        accentInk:  Color(hex: "D9E0BB"),
        sec:        Color(hex: "D88060"),
        secSoft:    Color(hex: "3A2418"),
        secInk:     Color(hex: "F0D6CB"),
        tertSoft:   Color(hex: "272616"),
        tertInk:    Color(hex: "C7BE93")
    )

    // Clay palette
    static let clayLight = ThemeTokens(
        bg:         Color(hex: "EFE6DA"),
        surface:    Color(hex: "F8F1E5"),
        surface2:   Color(hex: "EADDC9"),
        ink:        Color(hex: "1A1815"),
        mute:       Color(hex: "6B5F4F"),
        line:       Color(hex: "DECDB4"),
        accent:     Color(hex: "9C5A2D"),
        accentSoft: Color(hex: "EBD2B6"),
        accentInk:  Color(hex: "4A2710"),
        sec:        Color(hex: "3A5240"),
        secSoft:    Color(hex: "CDDAC9"),
        secInk:     Color(hex: "172418"),
        tertSoft:   Color(hex: "E2D2B5"),
        tertInk:    Color(hex: "5A4828")
    )

    static let clayDark = ThemeTokens(
        bg:         Color(hex: "16130E"),
        surface:    Color(hex: "211C15"),
        surface2:   Color(hex: "1A1610"),
        ink:        Color(hex: "F1E7D4"),
        mute:       Color(hex: "A39073"),
        line:       Color(hex: "2D2519"),
        accent:     Color(hex: "C7895A"),
        accentSoft: Color(hex: "322217"),
        accentInk:  Color(hex: "EBD2B6"),
        sec:        Color(hex: "86A189"),
        secSoft:    Color(hex: "1F2A20"),
        secInk:     Color(hex: "CDDAC9"),
        tertSoft:   Color(hex: "2A2317"),
        tertInk:    Color(hex: "C2A977")
    )

    // Stone palette
    static let stoneLight = ThemeTokens(
        bg:         Color(hex: "ECE7DF"),
        surface:    Color(hex: "F6F2EA"),
        surface2:   Color(hex: "E4DED2"),
        ink:        Color(hex: "1C1B17"),
        mute:       Color(hex: "6A6457"),
        line:       Color(hex: "D9D2C2"),
        accent:     Color(hex: "A8492C"),
        accentSoft: Color(hex: "EBD0C2"),
        accentInk:  Color(hex: "4A1A0C"),
        sec:        Color(hex: "566650"),
        secSoft:    Color(hex: "D7DDC9"),
        secInk:     Color(hex: "1F2A1B"),
        tertSoft:   Color(hex: "DCD3BD"),
        tertInk:    Color(hex: "544B33")
    )

    static let stoneDark = ThemeTokens(
        bg:         Color(hex: "15140F"),
        surface:    Color(hex: "1F1D17"),
        surface2:   Color(hex: "1A1813"),
        ink:        Color(hex: "EEE9DD"),
        mute:       Color(hex: "9D9580"),
        line:       Color(hex: "2A2820"),
        accent:     Color(hex: "C77559"),
        accentSoft: Color(hex: "321E14"),
        accentInk:  Color(hex: "EBD0C2"),
        sec:        Color(hex: "94A48A"),
        secSoft:    Color(hex: "222717"),
        secInk:     Color(hex: "D7DDC9"),
        tertSoft:   Color(hex: "27241A"),
        tertInk:    Color(hex: "BFB186")
    )

    static func resolve(palette: PaletteID, dark: Bool) -> ThemeTokens {
        switch (palette, dark) {
        case (.sand,  false): return .sandLight
        case (.sand,  true):  return .sandDark
        case (.olive, false): return .oliveLight
        case (.olive, true):  return .oliveDark
        case (.clay,  false): return .clayLight
        case (.clay,  true):  return .clayDark
        case (.stone, false): return .stoneLight
        case (.stone, true):  return .stoneDark
        }
    }
}
