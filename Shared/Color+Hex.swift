import SwiftUI

// Shared by the app and the widget extension.

// MARK: - Hex initializer

extension Color {
    /// Create a Color from a 0xRRGGBB hex value (+ optional alpha).
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red:   Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8)  & 0xFF) / 255,
            blue:  Double( hex        & 0xFF) / 255,
            opacity: alpha
        )
    }
}

// MARK: - CSS-angle linear gradients

extension LinearGradient {
    /// Build a LinearGradient from a CSS `linear-gradient(<deg>, …)` angle + stops.
    /// CSS: 0° = to top, 90° = to right (clockwise). SwiftUI y grows downward, handled below.
    static func css(_ angle: Double, _ stops: [Gradient.Stop]) -> LinearGradient {
        let r = angle * .pi / 180
        let s = sin(r), c = cos(r)
        let start = UnitPoint(x: 0.5 - 0.5 * s, y: 0.5 + 0.5 * c)
        let end   = UnitPoint(x: 0.5 + 0.5 * s, y: 0.5 - 0.5 * c)
        return LinearGradient(stops: stops, startPoint: start, endPoint: end)
    }
}
