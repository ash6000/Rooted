import SwiftUI

/// Compact affirmation card — screen 1a "Card · r24".
/// r24 · Surface bg · hairline border · pad 18/20 · gold eyebrow + Playfair 18/lh1.35 Shea text.
struct AffirmationCard: View {
    let eyebrow: String
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(eyebrow).rootedLabelStyle()
            Text(text)
                .font(.custom(RootedFont.serif, size: 18))
                .lineSpacing(18 * 0.35)      // line-height ≈ 1.35
                .foregroundStyle(RootedColor.shea)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 18)
        .padding(.horizontal, 20)
        .background(RootedColor.surface)
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(RootedColor.hairline, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }
}

#Preview {
    AffirmationCard(
        eyebrow: "Black Joy & Rest",
        text: "You don\u{2019}t have to earn your rest. You already deserve it."
    )
    .padding(24)
    .background(RootedColor.page)
}
