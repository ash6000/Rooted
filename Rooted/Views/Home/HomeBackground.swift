import SwiftUI

/// The shared app background (screens 1i dark / 1j light): a 175° warm wash with a top-center
/// gold glow, a bottom-right accent glow, and a subtle dot grain. The wash + appearance are
/// driven by the user's chosen `AppBackground` theme (Settings → Look & feel).
struct HomeBackground: View {
    let background: AppBackground

    var body: some View {
        GeometryReader { geo in
            let h = geo.size.height
            let w = geo.size.width
            ZStack {
                LinearGradient.css(175, background.baseStops)
                RadialGradient(colors: [glowTop, .clear],
                               center: UnitPoint(x: 0.5, y: -0.08),
                               startRadius: 0, endRadius: h * 0.65)
                RadialGradient(colors: [glowBottomRight, .clear],
                               center: UnitPoint(x: 0.9, y: 1.05),
                               startRadius: 0, endRadius: w * 0.8)
                GrainOverlay(color: grain)
            }
        }
    }

    private var isLight: Bool { background == .cream }

    private var glowTop: Color {
        Color(hex: 0xE9A94E).opacity(isLight ? 0.40 : 0.30)
    }
    private var glowBottomRight: Color {
        isLight ? Color(hex: 0xE8836B).opacity(0.28) : Color(hex: 0x38222F).opacity(0.85)
    }
    private var grain: Color {
        isLight ? Color(hex: 0x6E2E1B).opacity(0.08) : Color(hex: 0xF7EEE2).opacity(0.07)
    }
}

/// A tiled dot grain drawn on a 26px grid, matching the design's noise overlay.
private struct GrainOverlay: View {
    let color: Color

    var body: some View {
        Canvas { context, size in
            let step: CGFloat = 26
            let dot: CGFloat = 1.8
            var y: CGFloat = 2
            while y < size.height {
                var x: CGFloat = 2
                while x < size.width {
                    context.fill(Path(ellipseIn: CGRect(x: x, y: y, width: dot, height: dot)),
                                 with: .color(color))
                    x += step
                }
                y += step
            }
        }
        .allowsHitTesting(false)
    }
}
