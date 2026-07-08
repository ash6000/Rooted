import SwiftUI

/// The user-selectable app background theme (Settings → Look & feel). Controls BOTH the
/// background wash and the app's light/dark appearance — the dark washes need cream text, so
/// this replaces "follow system." Default is `.dusk`.
enum AppBackground: String, CaseIterable, Identifiable {
    case dusk, terracotta, goldenHour, emerald, cream

    var id: String { rawValue }

    /// Cream is the light look; every other theme is dark.
    var colorScheme: ColorScheme { self == .cream ? .light : .dark }

    /// Warm→umber base stops for the full-screen wash (kept dark enough for cream text);
    /// cream uses a light wash.
    var baseStops: [Gradient.Stop] {
        switch self {
        case .dusk:
            return [.init(color: Color(hex: 0x38222F), location: 0),
                    .init(color: Color(hex: 0x2A1712), location: 0.55),
                    .init(color: Color(hex: 0x1B120E), location: 1)]
        case .terracotta:
            return [.init(color: Color(hex: 0x5A281A), location: 0),
                    .init(color: Color(hex: 0x351710), location: 0.55),
                    .init(color: Color(hex: 0x1B0E09), location: 1)]
        case .goldenHour:
            return [.init(color: Color(hex: 0x4E3719), location: 0),
                    .init(color: Color(hex: 0x33220F), location: 0.55),
                    .init(color: Color(hex: 0x1B1208), location: 1)]
        case .emerald:
            return [.init(color: Color(hex: 0x1D4433), location: 0),
                    .init(color: Color(hex: 0x122A20), location: 0.55),
                    .init(color: Color(hex: 0x0C1A13), location: 1)]
        case .cream:
            return [.init(color: Color(hex: 0xF9EFDD), location: 0),
                    .init(color: Color(hex: 0xF5E7D0), location: 0.55),
                    .init(color: Color(hex: 0xF1DFC4), location: 1)]
        }
    }

    /// Small representative fill for the Settings swatch picker.
    @ViewBuilder var swatch: some View {
        switch self {
        case .dusk:       RootedGradient.dusk.background
        case .terracotta: RootedGradient.terracotta.background
        case .goldenHour: RootedGradient.goldenHour.background
        case .emerald:    RootedGradient.deepEmerald.background
        case .cream:      Color(hex: 0xF7EEE2)
        }
    }
}
