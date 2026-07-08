import SwiftUI

/// Adaptive palette for the Home + shell surfaces — dark (screen 1i) vs light (screen 1j).
/// Resolved from the environment color scheme; a manual override can drive this later (Jul 24).
struct RootedSurface {
    let heroText: Color
    let emphasis: Color
    let tagText: Color
    let tagFill: Color
    let tagStroke: Color
    let streakFlame: Color
    let streakText: Color
    let diamond: Color
    let iconCircleFill: Color
    let iconCircleStroke: Color
    let iconStroke: Color
    let savedFill: Color
    let hint: Color
    let tabBarFill: Color
    let tabBarStroke: Color
    let tabActive: Color
    let tabInactive: Color

    static func forScheme(_ scheme: ColorScheme) -> RootedSurface {
        scheme == .light ? .light : .dark
    }

    // Built with intermediate locals so the 17-arg initializer doesn't overload the type-checker.
    static let dark: RootedSurface = {
        let gold  = Color(hex: 0xE9A94E)
        let goldHi = Color(hex: 0xF2C069)
        let cream = Color(hex: 0xF5EADB)
        return RootedSurface(
            heroText:         Color(hex: 0xF9F1E4),
            emphasis:         goldHi,
            tagText:          goldHi,
            tagFill:          cream.opacity(0.08),
            tagStroke:        cream.opacity(0.13),
            streakFlame:      gold,
            streakText:       goldHi,
            diamond:          gold,
            iconCircleFill:   cream.opacity(0.09),
            iconCircleStroke: cream.opacity(0.15),
            iconStroke:       cream,
            savedFill:        gold,
            hint:             cream.opacity(0.40),
            tabBarFill:       Color(hex: 0x1B120E).opacity(0.55),
            tabBarStroke:     cream.opacity(0.10),
            tabActive:        goldHi,
            tabInactive:      cream.opacity(0.50)
        )
    }()

    static let light: RootedSurface = {
        let sienna = Color(hex: 0xA0522D)
        let terra  = Color(hex: 0xC4643B)
        let brown  = Color(hex: 0x6E2E1B)
        let espresso = Color(hex: 0x5C3421)
        return RootedSurface(
            heroText:         Color(hex: 0x33200F),
            emphasis:         sienna,
            tagText:          sienna,
            tagFill:          brown.opacity(0.08),
            tagStroke:        brown.opacity(0.15),
            streakFlame:      terra,
            streakText:       sienna,
            diamond:          terra,
            iconCircleFill:   Color(hex: 0xFFFCF6).opacity(0.65),
            iconCircleStroke: brown.opacity(0.15),
            iconStroke:       espresso,
            savedFill:        terra,
            hint:             espresso.opacity(0.45),
            tabBarFill:       Color(hex: 0xFFFCF6).opacity(0.60),
            tabBarStroke:     brown.opacity(0.12),
            tabActive:        sienna,
            tabInactive:      espresso.opacity(0.50)
        )
    }()
}
