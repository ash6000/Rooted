import SwiftUI

/// Onboarding 04 · Faith toggle (screen 1e).
struct FaithToggleView: View {
    @Binding var faithEnabled: Bool      // true = "Yes, include faith" (pre-selected)
    var onBack: () -> Void
    var onContinue: () -> Void

    var body: some View {
        ZStack {
            OnboardingBackground()
            VStack(spacing: 0) {
                OnboardingHeader(step: 3, onBack: onBack)
                Spacer(minLength: 12)
                heroGlyph.padding(.bottom, 28)
                VStack(spacing: 10) {
                    Text("Include faith-based affirmations?")
                        .font(.custom(RootedFont.serif, size: 32).weight(.semibold))
                        .lineSpacing(32 * 0.22)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color(hex: 0xF7EEE2))
                    Text("Some of our words draw on faith and spirit. Totally optional — your practice, your way.")
                        .font(.custom(RootedFont.sans, size: 15))
                        .lineSpacing(15 * 0.55)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.6))
                        .padding(.horizontal, 10)
                }
                Spacer(minLength: 28)
                VStack(spacing: 14) {
                    FaithCard(label: "Yes, include faith", description: "Weave in words of faith and grace.",
                              selected: faithEnabled) { faithEnabled = true }
                    FaithCard(label: "Not for me", description: "Keep my affirmations secular.",
                              selected: !faithEnabled) { faithEnabled = false }
                }
                Spacer(minLength: 24)
                VStack(spacing: 14) {
                    PrimaryButton(title: "Continue", action: onContinue)
                    Text("You can change this anytime in Settings.")
                        .font(.custom(RootedFont.sans, size: 13))
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.4))
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 8)
            .padding(.bottom, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
    }

    private var heroGlyph: some View {
        ZStack {
            Circle()
                .fill(RadialGradient(colors: [Color(hex: 0xE9A94E, alpha: 0.28), .clear],
                                     center: .center, startRadius: 0, endRadius: 75))
                .frame(width: 150, height: 150)
            Circle().stroke(Color(hex: 0xE9A94E, alpha: 0.5), lineWidth: 1).frame(width: 96, height: 96)
            Circle().stroke(Color(hex: 0xE9A94E, alpha: 0.75), lineWidth: 1).frame(width: 58, height: 58)
            RoundedRectangle(cornerRadius: 2, style: .continuous)
                .fill(Color(hex: 0xE9A94E)).frame(width: 16, height: 16).rotationEffect(.degrees(45))
        }
    }
}

private struct FaithCard: View {
    let label: String
    let description: String
    let selected: Bool
    var onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 14) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(label)
                        .font(.custom(RootedFont.sans, size: 17).weight(.semibold))
                        .foregroundStyle(Color(hex: 0xF7EEE2))
                    Text(description)
                        .font(.custom(RootedFont.sans, size: 13))
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.55))
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 8)
                indicator
            }
            .padding(20)
            .frame(maxWidth: .infinity)
            .background { cardBackground }
            .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(selected ? Color(hex: 0xE9A94E) : Color(hex: 0xF5EADB, alpha: 0.09), lineWidth: 1.5))
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder private var cardBackground: some View {
        if selected {
            LinearGradient.css(135, [
                .init(color: Color(hex: 0xE9A94E, alpha: 0.20), location: 0),
                .init(color: Color(hex: 0xC4643B, alpha: 0.12), location: 1),
            ])
        } else {
            Color(hex: 0x2A1B15)
        }
    }

    private var indicator: some View {
        ZStack {
            Circle().fill(selected ? Color(hex: 0xE9A94E) : Color.clear)
                .overlay(Circle().stroke(selected ? Color.clear : Color(hex: 0xF5EADB, alpha: 0.25), lineWidth: 1.5))
            if selected {
                Image(systemName: "checkmark").font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Color(hex: 0x241209))
            }
        }
        .frame(width: 26, height: 26)
    }
}

#Preview {
    StatefulFaithPreview().preferredColorScheme(.dark)
}

private struct StatefulFaithPreview: View {
    @State private var f = true
    var body: some View { FaithToggleView(faithEnabled: $f, onBack: {}, onContinue: {}) }
}
