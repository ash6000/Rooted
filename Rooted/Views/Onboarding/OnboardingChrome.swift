import SwiftUI

/// The 5-dot onboarding progress bar (screens 1c–1g). Steps: 1 Identity · 2 Themes · 3 Faith ·
/// 4 Time · 5 Notifications (3–5 arrive Jul 18).
struct OnboardingProgress: View {
    let step: Int          // 1-based current step
    var total: Int = 5

    var body: some View {
        HStack(spacing: 6) {
            ForEach(1...total, id: \.self) { i in
                Capsule()
                    .fill(color(i))
                    .frame(width: i == step ? 22 : 5, height: 5)
            }
        }
    }

    private func color(_ i: Int) -> Color {
        if i == step { return Color(hex: 0xE9A94E) }
        if i < step  { return Color(hex: 0xE9A94E, alpha: 0.5) }
        return Color(hex: 0xF5EADB, alpha: 0.2)
    }
}

/// Onboarding header: back chevron (optional) · progress dots · balancing spacer.
struct OnboardingHeader: View {
    let step: Int
    var onBack: (() -> Void)?

    var body: some View {
        HStack {
            if let onBack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.7))
                        .frame(width: 40, height: 40)
                        .background(Circle().fill(Color(hex: 0xF5EADB, alpha: 0.07)))
                }
                .buttonStyle(.plain)
            } else {
                Color.clear.frame(width: 40, height: 40)
            }
            Spacer()
            OnboardingProgress(step: step)
            Spacer()
            Color.clear.frame(width: 40, height: 40)
        }
    }
}

/// Shared dark onboarding background (screens 1c–1g).
struct OnboardingBackground: View {
    var body: some View {
        LinearGradient.css(180, [
            .init(color: Color(hex: 0x241713), location: 0),
            .init(color: Color(hex: 0x1B120E), location: 1),
        ])
        .ignoresSafeArea()
    }
}

/// The warm hero background for the Welcome screen (1b).
struct WelcomeBackground: View {
    var body: some View {
        ZStack {
            LinearGradient.css(170, [
                .init(color: Color(hex: 0x38222F), location: 0),
                .init(color: Color(hex: 0x2A1712), location: 0.55),
                .init(color: Color(hex: 0x1B120E), location: 1),
            ])
            RadialGradient(colors: [Color(hex: 0xE9A94E, alpha: 0.35), .clear],
                           center: UnitPoint(x: 0.5, y: -0.05), startRadius: 0, endRadius: 420)
            RadialGradient(colors: [Color(hex: 0xC4643B, alpha: 0.28), .clear],
                           center: UnitPoint(x: 0.85, y: 1.0), startRadius: 0, endRadius: 360)
        }
        .ignoresSafeArea()
    }
}
