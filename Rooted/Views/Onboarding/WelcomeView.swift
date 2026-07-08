import SwiftUI

/// Onboarding 01 · Welcome (screen 1b).
struct WelcomeView: View {
    var onContinue: () -> Void

    var body: some View {
        ZStack {
            WelcomeBackground()
            VStack(spacing: 0) {
                wordmark
                Spacer(minLength: 28)
                headline
                Spacer(minLength: 22)
                sampleCard
                Spacer(minLength: 26)
                PrimaryButton(title: "Get started", action: onContinue)
            }
            .padding(.horizontal, 28)
            .padding(.top, 44)
            .padding(.bottom, 24)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var wordmark: some View {
        HStack(spacing: 8) {
            RoundedRectangle(cornerRadius: 1.5, style: .continuous)
                .fill(Color(hex: 0xE9A94E)).frame(width: 8, height: 8).rotationEffect(.degrees(45))
            Text("Rooted")
                .font(.custom(RootedFont.serif, size: 24).weight(.semibold)).italic()
                .foregroundStyle(Color(hex: 0xF7EEE2))
        }
    }

    private var headline: some View {
        VStack(spacing: 14) {
            (Text("Words that ") + Text("sound like us.").italic().foregroundStyle(Color(hex: 0xF2C069)))
                .font(.custom(RootedFont.serif, size: 41).weight(.medium))
                .tracking(-0.41)
                .lineSpacing(41 * 0.18)
                .multilineTextAlignment(.center)
                .foregroundStyle(Color(hex: 0xF7EEE2))
            Text("Daily affirmations rooted in the Black experience — made for all of us.")
                .font(.custom(RootedFont.sans, size: 16))
                .lineSpacing(16 * 0.5)
                .multilineTextAlignment(.center)
                .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.65))
                .padding(.horizontal, 12)
        }
    }

    private var sampleCard: some View {
        VStack(alignment: .leading, spacing: 22) {
            Text("BLACK JOY & REST")
                .font(.custom(RootedFont.sans, size: 11).weight(.bold)).tracking(1.76).textCase(.uppercase)
                .foregroundStyle(Color(hex: 0x1B120E, alpha: 0.65))
            Text("You don\u{2019}t have to earn your rest. You already deserve it.")
                .font(.custom(RootedFont.serif, size: 26).weight(.medium))
                .lineSpacing(26 * 0.32)
                .foregroundStyle(Color(hex: 0xFBF3E6))
                .fixedSize(horizontal: false, vertical: true)
            HStack {
                Text("rooted").font(.custom(RootedFont.serif, size: 14)).italic()
                    .foregroundStyle(Color(hex: 0xFBF3E6, alpha: 0.75))
                Spacer()
                RoundedRectangle(cornerRadius: 1, style: .continuous)
                    .fill(Color(hex: 0xFBF3E6, alpha: 0.75)).frame(width: 7, height: 7).rotationEffect(.degrees(45))
            }
        }
        .padding(EdgeInsets(top: 34, leading: 28, bottom: 22, trailing: 28))
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RootedGradient.terracotta.background)
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
    }
}

#Preview {
    WelcomeView(onContinue: {}).preferredColorScheme(.dark)
}
