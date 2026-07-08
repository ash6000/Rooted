import SwiftUI

/// Onboarding 06 · Notification pre-permission (screen 1g).
/// Informational only for now — both buttons finish onboarding. Actual permission request +
/// local-reminder scheduling are deferred (wired later, toward the end).
struct NotificationPrimerView: View {
    let time: Date
    var onBack: () -> Void
    var onFinish: () -> Void

    private var timeString: String { time.formatted(date: .omitted, time: .shortened) }

    var body: some View {
        ZStack {
            background
            VStack(spacing: 0) {
                OnboardingHeader(step: 5, onBack: onBack)
                Spacer(minLength: 16)
                mockBanner
                Spacer(minLength: 28)
                VStack(spacing: 12) {
                    Text("Your daily reminder, right on time.")
                        .font(.custom(RootedFont.serif, size: 33).weight(.semibold))
                        .lineSpacing(33 * 0.2).multilineTextAlignment(.center)
                        .foregroundStyle(Color(hex: 0xF7EEE2))
                    Text("One notification a day. No streak guilt, no spam — just your word, at \(timeString).")
                        .font(.custom(RootedFont.sans, size: 15))
                        .lineSpacing(15 * 0.55).multilineTextAlignment(.center)
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.6))
                        .padding(.horizontal, 8)
                }
                Spacer(minLength: 28)
                VStack(spacing: 16) {
                    PrimaryButton(title: "Turn on notifications", action: onFinish)
                    Button(action: onFinish) {
                        Text("Maybe later")
                            .font(.custom(RootedFont.sans, size: 15))
                            .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.45))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 8)
            .padding(.bottom, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
    }

    private var background: some View {
        ZStack {
            LinearGradient.css(180, [
                .init(color: Color(hex: 0x2A1712), location: 0),
                .init(color: Color(hex: 0x1B120E), location: 1),
            ])
            RadialGradient(colors: [Color(hex: 0xE9A94E, alpha: 0.28), .clear],
                           center: UnitPoint(x: 0.5, y: -0.05), startRadius: 0, endRadius: 320)
        }
        .ignoresSafeArea()
    }

    private var mockBanner: some View {
        VStack(spacing: 10) {
            HStack(alignment: .top, spacing: 12) {
                appIcon
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text("Rooted").font(.custom(RootedFont.sans, size: 15).weight(.semibold))
                            .foregroundStyle(Color(hex: 0xF7EEE2))
                        Spacer()
                        Text(timeString).font(.custom(RootedFont.sans, size: 12))
                            .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.4))
                    }
                    Text("Your joy is an act of resistance. Protect it.")
                        .font(.custom(RootedFont.sans, size: 14)).lineSpacing(14 * 0.45)
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.8))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(EdgeInsets(top: 16, leading: 18, bottom: 16, trailing: 18))
            .frame(maxWidth: .infinity)
            .background(Color(hex: 0xF5EADB, alpha: 0.10))
            .overlay(RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(Color(hex: 0xF5EADB, alpha: 0.14), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))

            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(hex: 0xF5EADB, alpha: 0.06)).frame(height: 34).padding(.horizontal, 22)
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color(hex: 0xF5EADB, alpha: 0.035)).frame(height: 26).padding(.horizontal, 44)
        }
    }

    private var appIcon: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(LinearGradient.goldButton).frame(width: 42, height: 42)
            RoundedRectangle(cornerRadius: 1.5, style: .continuous)
                .fill(Color(hex: 0x241209)).frame(width: 10, height: 10).rotationEffect(.degrees(45))
        }
    }
}

#Preview {
    NotificationPrimerView(
        time: Calendar.current.date(bySettingHour: 8, minute: 0, second: 0, of: Date()) ?? Date(),
        onBack: {}, onFinish: {}
    )
    .preferredColorScheme(.dark)
}
