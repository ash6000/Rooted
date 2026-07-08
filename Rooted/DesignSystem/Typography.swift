import SwiftUI

/// Rooted type scale — Playfair Display (affirmations, serif) + DM Sans (all UI), per screen 1a.
///
/// Both are bundled as variable fonts (see Resources/Fonts + Info.plist `UIAppFonts`).
/// Family names after registration: "Playfair Display" and "DM Sans". On iOS 17 the
/// `.weight(_:)` modifier drives the fonts' `wght` axis. If a weight ever looks off, swap in
/// the matching static instance (see SETUP.md).
enum RootedFont {
    static let serif = "Playfair Display"
    static let sans  = "DM Sans"

    /// Affirmation / display — Playfair 500, ~38 (screens use 36–40).
    static func affirmation(_ size: CGFloat = 38) -> Font {
        .custom(serif, size: size).weight(.medium)
    }
    /// Screen title — Playfair 600, 28.
    static let title     = Font.custom(serif, size: 28).weight(.semibold)
    /// Large screen title (Saved / Settings headers) — Playfair 600, 32.
    static let screenTitle = Font.custom(serif, size: 32).weight(.semibold)
    /// Body — DM Sans regular, 17.
    static let body      = Font.custom(sans, size: 17)
    /// Secondary — DM Sans, 15 (pair with `RootedColor.secondaryText`).
    static let secondary = Font.custom(sans, size: 15)
    /// Label / theme tag — DM Sans 600, 12, uppercase, .14em tracking.
    static let label     = Font.custom(sans, size: 12).weight(.semibold)
    /// Button label — DM Sans 600, 17.
    static let button    = Font.custom(sans, size: 17).weight(.semibold)
}

extension View {
    /// 12px uppercase gold eyebrow/label with .14em tracking (screen 1a "Label / Theme tag").
    func rootedLabelStyle() -> some View {
        self.font(RootedFont.label)
            .tracking(1.68)              // .14em × 12px
            .textCase(.uppercase)
            .foregroundStyle(RootedColor.goldenHour)
    }
}
