import WidgetKit
import SwiftUI
import AppIntents

/// User-selectable style for the Daily Word widget (design canvas t2).
enum WidgetStyle: String, CaseIterable, AppEnum {
    case dusk, terracotta, minimal

    static var typeDisplayRepresentation: TypeDisplayRepresentation { "Style" }
    static var caseDisplayRepresentations: [WidgetStyle: DisplayRepresentation] {
        [.dusk: "Dusk", .terracotta: "Terracotta", .minimal: "Minimal"]
    }
}

/// The "Edit Widget" configuration — lets the user pick a style.
struct DailyWordConfig: WidgetConfigurationIntent {
    static var title: LocalizedStringResource { "Daily Word" }
    static var description: IntentDescription { "Choose a look for your daily affirmation." }

    @Parameter(title: "Style", default: .dusk)
    var style: WidgetStyle
}

// MARK: - Per-style visual palette

extension WidgetStyle {
    var text: Color {
        switch self {
        case .dusk:       Color(hex: 0xF9F1E4)
        case .terracotta: Color(hex: 0xFBF3E6)
        case .minimal:    Color(hex: 0x33200F)
        }
    }
    var eyebrow: Color {
        switch self {
        case .dusk:       Color(hex: 0xF2C069)
        case .terracotta: Color(hex: 0x1B120E, alpha: 0.60)
        case .minimal:    Color(hex: 0xA0522D)
        }
    }
    var diamond: Color {
        switch self {
        case .dusk:       Color(hex: 0xE9A94E)
        case .terracotta: Color(hex: 0x1B120E, alpha: 0.60)
        case .minimal:    Color(hex: 0xC4643B)
        }
    }
    var wordmark: Color {
        switch self {
        case .dusk:       Color(hex: 0xF5EADB, alpha: 0.55)
        case .terracotta: Color(hex: 0xFBF3E6, alpha: 0.70)
        case .minimal:    Color(hex: 0x33200F, alpha: 0.50)
        }
    }
    var streakTint: Color { self == .terracotta ? Color(hex: 0x1B120E, alpha: 0.60)
                                                 : (self == .minimal ? Color(hex: 0xA0522D) : Color(hex: 0xF2C069)) }
    var flameTint: Color { self == .minimal ? Color(hex: 0xC4643B) : Color(hex: 0xE9A94E) }

    var hasTexture: Bool { self != .minimal }
    var textureTint: Color {
        self == .terracotta ? Color(hex: 0x241209, alpha: 0.10) : Color(hex: 0xF7EEE2, alpha: 0.08)
    }

    @ViewBuilder var background: some View {
        switch self {
        case .dusk:
            ZStack {
                LinearGradient.css(170, [
                    .init(color: Color(hex: 0x38222F), location: 0),
                    .init(color: Color(hex: 0x2A1712), location: 0.55),
                    .init(color: Color(hex: 0x1B120E), location: 1),
                ])
                RadialGradient(colors: [Color(hex: 0xE9A94E, alpha: 0.45), .clear],
                               center: UnitPoint(x: 0.5, y: -0.05), startRadius: 0, endRadius: 170)
            }
        case .terracotta:
            LinearGradient.css(160, [
                .init(color: Color(hex: 0xE8836B), location: 0),
                .init(color: Color(hex: 0xC4643B), location: 0.45),
                .init(color: Color(hex: 0x6E2E1B), location: 1),
            ])
        case .minimal:
            Color(hex: 0xF7EEE2)
        }
    }
}
