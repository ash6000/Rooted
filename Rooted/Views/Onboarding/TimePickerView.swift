import SwiftUI

/// Onboarding 05 · Daily time picker (screen 1f).
struct TimePickerView: View {
    @Binding var time: Date
    var onBack: () -> Void
    var onContinue: () -> Void

    private var timeString: String { time.formatted(date: .omitted, time: .shortened) }

    var body: some View {
        ZStack {
            OnboardingBackground()
            VStack(alignment: .leading, spacing: 0) {
                OnboardingHeader(step: 4, onBack: onBack)
                VStack(alignment: .leading, spacing: 10) {
                    Text("When do you want your daily word?")
                        .font(.custom(RootedFont.serif, size: 32).weight(.semibold))
                        .lineSpacing(32 * 0.2)
                        .foregroundStyle(Color(hex: 0xF7EEE2))
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Meet yourself at the same time each day.")
                        .font(.custom(RootedFont.sans, size: 15))
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.6))
                }
                .padding(.top, 36)

                presetRow.padding(.top, 24)

                DatePicker("", selection: $time, displayedComponents: .hourAndMinute)
                    .datePickerStyle(.wheel)
                    .labelsHidden()
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .background(Color(hex: 0x2A1B15))
                    .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .stroke(Color(hex: 0xF5EADB, alpha: 0.08), lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                    .padding(.top, 20)

                preview.padding(.top, 24)

                Spacer(minLength: 16)
                PrimaryButton(title: "Set my time", action: onContinue)
            }
            .padding(.horizontal, 24)
            .padding(.top, 8)
            .padding(.bottom, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
    }

    private var presetRow: some View {
        HStack(spacing: 10) {
            presetChip("Morning", hour: 8)
            presetChip("Midday", hour: 12)
            presetChip("Evening", hour: 20)
            Spacer(minLength: 0)
        }
    }

    private func presetChip(_ label: String, hour: Int) -> some View {
        let comps = Calendar.current.dateComponents([.hour, .minute], from: time)
        let selected = comps.hour == hour && comps.minute == 0
        return Button {
            if let t = Calendar.current.date(bySettingHour: hour, minute: 0, second: 0, of: time) { time = t }
        } label: {
            Text(label)
                .font(.custom(RootedFont.sans, size: 14).weight(selected ? .semibold : .regular))
                .foregroundStyle(selected ? Color(hex: 0xF2C069) : Color(hex: 0xF5EADB))
                .padding(.vertical, 10).padding(.horizontal, 16)
                .background(selected ? Color(hex: 0xE9A94E, alpha: 0.16) : Color(hex: 0xF5EADB, alpha: 0.07))
                .overlay(Capsule().stroke(selected ? Color(hex: 0xE9A94E) : Color(hex: 0xF5EADB, alpha: 0.15), lineWidth: 1))
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }

    private var preview: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("EVERY DAY AT \(timeString) YOU\u{2019}LL GET")
                .font(.custom(RootedFont.sans, size: 11).weight(.semibold)).tracking(1.54).textCase(.uppercase)
                .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.4))
            HStack(alignment: .top, spacing: 12) {
                appIcon
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text("Rooted").font(.custom(RootedFont.sans, size: 14).weight(.semibold))
                            .foregroundStyle(Color(hex: 0xF7EEE2))
                        Spacer()
                        Text("now").font(.custom(RootedFont.sans, size: 12))
                            .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.4))
                    }
                    Text("Your morning word is ready. \u{201C}You come from people who survived far worse\u{2026}\u{201D}")
                        .font(.custom(RootedFont.sans, size: 13)).lineSpacing(13 * 0.4)
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.75))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding(EdgeInsets(top: 14, leading: 16, bottom: 14, trailing: 16))
            .background(Color(hex: 0xF5EADB, alpha: 0.09))
            .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(Color(hex: 0xF5EADB, alpha: 0.12), lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
    }

    private var appIcon: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 9, style: .continuous)
                .fill(LinearGradient.goldButton).frame(width: 38, height: 38)
            RoundedRectangle(cornerRadius: 1.5, style: .continuous)
                .fill(Color(hex: 0x241209)).frame(width: 9, height: 9).rotationEffect(.degrees(45))
        }
    }
}

#Preview {
    StatefulTimePreview().preferredColorScheme(.dark)
}

private struct StatefulTimePreview: View {
    @State private var t = Calendar.current.date(bySettingHour: 8, minute: 0, second: 0, of: Date()) ?? Date()
    var body: some View { TimePickerView(time: $t, onBack: {}, onContinue: {}) }
}
