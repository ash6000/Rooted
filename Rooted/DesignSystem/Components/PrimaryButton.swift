import SwiftUI

/// Gold gradient CTA — screen 1a "Primary button".
/// h56 · r28 · gradient 135° #E9A94E→#C4643B · text #241209 · DM Sans 17/600 · soft gold shadow.
struct PrimaryButton: View {
    let title: String
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(RootedFont.button)
                .foregroundStyle(RootedColor.onGold)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(LinearGradient.goldButton)
                .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                .shadow(color: Color(hex: 0xE9A94E, alpha: 0.25), radius: 14, x: 0, y: 10)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    PrimaryButton(title: "Get started")
        .padding(24)
        .background(RootedColor.page)
}
