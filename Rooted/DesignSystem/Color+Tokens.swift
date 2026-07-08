import SwiftUI

// Note: `Color(hex:)` and `LinearGradient.css` live in Shared/Color+Hex.swift (shared with the widget).

// MARK: - Named color tokens (screen 1a — "Rooted iOS UI")

/// Rooted's color palette. Dark mode is the hero aesthetic.
enum RootedColor {
    static let umber        = Color(hex: 0x1B120E)   // deepest base
    static let page         = Color(hex: 0x171110)   // app background
    static let aubergine    = Color(hex: 0x38222F)   // plum base
    static let surface      = Color(hex: 0x2A1B15)   // cards
    static let shea         = Color(hex: 0xF7EEE2)   // primary cream text
    static let sheaDim      = Color(hex: 0xF5EADB)   // dimmer cream
    static let goldenHour   = Color(hex: 0xE9A94E)   // primary gold accent
    static let goldenHourHi = Color(hex: 0xF2C069)   // gold highlight / hover
    static let onGold       = Color(hex: 0x241209)   // text on gold buttons
    static let terracotta   = Color(hex: 0xC4643B)
    static let warmCoral    = Color(hex: 0xE8836B)
    static let emerald      = Color(hex: 0x3E8E6E)

    // Translucent UI fills / strokes (from 1a component specs)
    static let softFill      = Color(hex: 0xF5EADB, alpha: 0.07)
    static let softStroke    = Color(hex: 0xF5EADB, alpha: 0.16)
    static let chipStroke    = Color(hex: 0xF5EADB, alpha: 0.15)
    static let goldFill      = Color(hex: 0xE9A94E, alpha: 0.16)
    static let hairline      = Color(hex: 0xF5EADB, alpha: 0.08)
    static let secondaryText = Color(hex: 0xF5EADB, alpha: 0.60)
}

// MARK: - Gold CTA gradient

extension LinearGradient {
    /// Gold CTA gradient — 135° #E9A94E → #C4643B.
    static let goldButton = LinearGradient.css(135, [
        .init(color: Color(hex: 0xE9A94E), location: 0),
        .init(color: Color(hex: 0xC4643B), location: 1),
    ])
}

// MARK: - Theme gradients ("warm light")

/// The four signature background gradients from the design. Each theme maps to one.
enum RootedGradient: String, CaseIterable, Codable {
    case dusk, goldenHour, terracotta, deepEmerald

    /// Full-bleed background view for this gradient (matches screen 1a).
    @ViewBuilder var background: some View {
        switch self {
        case .dusk:
            ZStack {
                LinearGradient.css(165, [
                    .init(color: Color(hex: 0x38222F), location: 0),
                    .init(color: Color(hex: 0x2A1712), location: 0.55),
                    .init(color: Color(hex: 0x1B120E), location: 1),
                ])
                RadialGradient(
                    colors: [Color(hex: 0xE9A94E, alpha: 0.32), .clear],
                    center: .top, startRadius: 0, endRadius: 520
                )
            }
        case .goldenHour:
            LinearGradient.css(160, [
                .init(color: Color(hex: 0xE9A94E), location: 0),
                .init(color: Color(hex: 0x8E4E22), location: 0.70),
                .init(color: Color(hex: 0x4A2412), location: 1),
            ])
        case .terracotta:
            LinearGradient.css(160, [
                .init(color: Color(hex: 0xE8836B), location: 0),
                .init(color: Color(hex: 0xC4643B), location: 0.45),
                .init(color: Color(hex: 0x6E2E1B), location: 1),
            ])
        case .deepEmerald:
            LinearGradient.css(160, [
                .init(color: Color(hex: 0x3E8E6E), location: 0),
                .init(color: Color(hex: 0x1F4A38), location: 0.60),
                .init(color: Color(hex: 0x122A20), location: 1),
            ])
        }
    }
}

// MARK: - Saved-card styling (screen 1m)

extension RootedGradient {
    /// A compact 2-stop card background (Saved cards) — darker than the full-bleed `background`.
    var cardBackground: LinearGradient {
        let stops: [Gradient.Stop]
        switch self {
        case .dusk:
            stops = [.init(color: Color(hex: 0x38222F), location: 0), .init(color: Color(hex: 0x1B120E), location: 1)]
        case .goldenHour:
            stops = [.init(color: Color(hex: 0x8E4E22), location: 0), .init(color: Color(hex: 0x4A2412), location: 1)]
        case .terracotta:
            stops = [.init(color: Color(hex: 0x7A3222), location: 0), .init(color: Color(hex: 0x3A1B12), location: 1)]
        case .deepEmerald:
            stops = [.init(color: Color(hex: 0x1F4A38), location: 0), .init(color: Color(hex: 0x122A20), location: 1)]
        }
        return LinearGradient.css(165, stops)
    }

    /// Theme-tinted eyebrow color for Saved cards.
    var accentText: Color {
        switch self {
        case .dusk, .goldenHour: Color(hex: 0xF2C069)
        case .terracotta:        Color(hex: 0xF5C9B5)
        case .deepEmerald:       Color(hex: 0x8FD4B4)
        }
    }
}

