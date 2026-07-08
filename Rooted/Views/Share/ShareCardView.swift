import SwiftUI

/// Identifies an affirmation to share — works for both `Affirmation` and `SavedAffirmation`
/// (both expose `text` + `themeKey`).
struct SharePayload: Identifiable {
    let id = UUID()
    let text: String
    let themeKey: String
}

/// The 9:16 shareable affirmation card — serves as both the on-screen preview and the exported
/// image source (rendered fixed at 252×448, upscaled by `ImageRenderer`). No format caption here
/// (that's a preview-only affordance drawn by the composer).
struct ShareCardView: View {
    let text: String
    let style: ShareStyle
    var showWatermark: Bool = true

    var body: some View {
        ZStack {
            style.background
            dotTexture
            VStack(spacing: 22) {
                RoundedRectangle(cornerRadius: 1.5, style: .continuous)
                    .fill(Color(hex: 0xE9A94E)).frame(width: 8, height: 8).rotationEffect(.degrees(45))
                Text(text)
                    .font(.custom(RootedFont.serif, size: 24).weight(.medium))
                    .lineSpacing(24 * 0.38)
                    .multilineTextAlignment(.center)
                    .lineLimit(10)
                    .minimumScaleFactor(0.6)
                    .foregroundStyle(Color(hex: 0xF9F1E4))
                    .fixedSize(horizontal: false, vertical: true)
                if showWatermark {
                    HStack(spacing: 6) {
                        RoundedRectangle(cornerRadius: 1, style: .continuous)
                            .fill(Color(hex: 0xE9A94E)).frame(width: 5, height: 5).rotationEffect(.degrees(45))
                        Text("rooted").font(.custom(RootedFont.serif, size: 13)).italic()
                            .foregroundStyle(Color(hex: 0xF5EADB))
                    }
                    .opacity(0.7)
                }
            }
            .padding(.horizontal, 28)
            .padding(.vertical, 36)
        }
        .frame(width: 252, height: 448)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var dotTexture: some View {
        Canvas { ctx, size in
            let step: CGFloat = 22, r: CGFloat = 1.1
            var y: CGFloat = 2
            while y < size.height {
                var x: CGFloat = 2
                while x < size.width {
                    ctx.fill(Path(ellipseIn: CGRect(x: x, y: y, width: r * 2, height: r * 2)),
                             with: .color(Color(hex: 0xF7EEE2, alpha: 0.08)))
                    x += step
                }
                y += step
            }
        }
        .allowsHitTesting(false)
    }
}

#Preview {
    HStack(spacing: 12) {
        ShareCardView(text: "You are allowed to take up space, unapologetically.", style: .dusk)
        ShareCardView(text: "Your rest is productive.", style: .kente)
    }
    .padding()
    .background(Color.black)
}
