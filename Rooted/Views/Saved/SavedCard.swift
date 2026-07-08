import SwiftUI

/// A saved affirmation card (screen 1m): per-theme gradient, theme eyebrow + Playfair body +
/// footer with a filled bookmark (tap → unsave) and a share button (stub until Jul 19).
struct SavedCard: View {
    let item: SavedAffirmation
    let onUnsave: () -> Void
    let onShare: () -> Void

    private var gradient: RootedGradient {
        ThemeCatalog.theme(for: item.themeKey)?.gradient ?? .dusk
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(ThemeCatalog.title(for: item.themeKey))
                .font(.custom(RootedFont.sans, size: 9).weight(.bold))
                .tracking(1.17)
                .textCase(.uppercase)
                .foregroundStyle(gradient.accentText)
            Text(item.text)
                .font(.custom(RootedFont.serif, size: 15))
                .lineSpacing(6)
                .foregroundStyle(RootedColor.shea)
                .frame(maxWidth: .infinity, alignment: .leading)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
            HStack {
                Button(action: onUnsave) {
                    Image(systemName: "bookmark.fill").foregroundStyle(RootedColor.goldenHour)
                }
                .buttonStyle(.plain)
                Spacer()
                Button(action: onShare) {
                    Image(systemName: "square.and.arrow.up").foregroundStyle(RootedColor.sheaDim.opacity(0.6))
                }
                .buttonStyle(.plain)
            }
            .font(.system(size: 14))
        }
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 152, alignment: .topLeading)
        .background(gradient.cardBackground)
        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(RootedColor.hairline, lineWidth: 1))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}
