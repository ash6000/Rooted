import SwiftUI

/// Background styles for the share card. The first four reuse the app's `RootedGradient`;
/// the last two are drawn patterns (approximations of the design's repeating gradients).
enum ShareStyle: String, CaseIterable, Identifiable {
    case dusk, terracotta, goldenHour, emerald, stripe, kente
    var id: String { rawValue }

    /// The share style matching a theme's gradient (used as the composer's default selection).
    static func from(_ gradient: RootedGradient) -> ShareStyle {
        switch gradient {
        case .dusk:        return .dusk
        case .terracotta:  return .terracotta
        case .goldenHour:  return .goldenHour
        case .deepEmerald: return .emerald
        }
    }

    @ViewBuilder var background: some View {
        switch self {
        case .dusk:       RootedGradient.dusk.background
        case .terracotta: RootedGradient.terracotta.background
        case .goldenHour: RootedGradient.goldenHour.background
        case .emerald:    RootedGradient.deepEmerald.background
        case .stripe:     StripePattern()
        case .kente:      KentePattern()
        }
    }
}

/// Diagonal repeating stripe — approximates `repeating-linear-gradient(45deg,#2A1B15,#38222F)`.
struct StripePattern: View {
    var body: some View {
        Canvas { ctx, size in
            ctx.fill(Path(CGRect(origin: .zero, size: size)), with: .color(Color(hex: 0x2A1B15)))
            let band = max(size.width, size.height) * 0.06
            let period = band * 2
            var offset = -size.height
            while offset < size.width {
                var p = Path()
                p.move(to: CGPoint(x: offset, y: 0))
                p.addLine(to: CGPoint(x: offset + band, y: 0))
                p.addLine(to: CGPoint(x: offset + band + size.height, y: size.height))
                p.addLine(to: CGPoint(x: offset + size.height, y: size.height))
                p.closeSubpath()
                ctx.fill(p, with: .color(Color(hex: 0x38222F)))
                offset += period
            }
        }
    }
}

/// Kente-adjacent conic — approximates `repeating-conic-gradient(#C4643B,#8E4E22)` (8 wedges).
struct KentePattern: View {
    var body: some View {
        let a = Color(hex: 0xC4643B), b = Color(hex: 0x8E4E22)
        let stops: [Gradient.Stop] = (0..<8).flatMap { i -> [Gradient.Stop] in
            let c = i % 2 == 0 ? a : b
            return [.init(color: c, location: Double(i) / 8.0),
                    .init(color: c, location: Double(i + 1) / 8.0)]
        }
        return AngularGradient(gradient: Gradient(stops: stops), center: .center).opacity(0.9)
    }
}
