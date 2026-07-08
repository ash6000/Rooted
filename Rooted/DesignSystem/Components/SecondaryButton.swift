import SwiftUI

/// Soft secondary button — screen 1a "Soft secondary".
/// h56 · r28 · fill rgba(245,234,219,.07) · 1px hairline border · Shea text 17/500.
struct SecondaryButton: View {
    let title: String
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.custom(RootedFont.sans, size: 17).weight(.medium))
                .foregroundStyle(RootedColor.sheaDim)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(RootedColor.softFill)
                .overlay(
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .stroke(RootedColor.softStroke, lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    SecondaryButton(title: "Not for me")
        .padding(24)
        .background(RootedColor.page)
}
