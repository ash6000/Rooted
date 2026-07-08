import SwiftUI

/// Onboarding 02 · Identity select (screen 1c).
struct IdentitySelectView: View {
    @Binding var selection: IdentitySegment?
    var onBack: () -> Void
    var onContinue: () -> Void

    var body: some View {
        ZStack {
            OnboardingBackground()
            VStack(alignment: .leading, spacing: 0) {
                OnboardingHeader(step: 1, onBack: onBack)
                VStack(alignment: .leading, spacing: 10) {
                    Text("Who\u{2019}s this for?")
                        .font(.custom(RootedFont.serif, size: 32).weight(.semibold))
                        .foregroundStyle(Color(hex: 0xF7EEE2))
                    Text("We\u{2019}ll shape your daily words around you. You can change this anytime.")
                        .font(.custom(RootedFont.sans, size: 15))
                        .lineSpacing(15 * 0.5)
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.6))
                }
                .padding(.top, 36)

                VStack(spacing: 14) {
                    ForEach(IdentitySegment.allCases, id: \.self) { seg in
                        IdentityCard(segment: seg, selected: selection == seg) { selection = seg }
                    }
                }
                .padding(.top, 32)

                Spacer(minLength: 24)
                PrimaryButton(title: "Continue", action: onContinue)
                    .disabled(selection == nil)
                    .opacity(selection == nil ? 0.5 : 1)
            }
            .padding(.horizontal, 24)
            .padding(.top, 8)
            .padding(.bottom, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
    }
}

private struct IdentityCard: View {
    let segment: IdentitySegment
    let selected: Bool
    var onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 16) {
                puck
                VStack(alignment: .leading, spacing: 3) {
                    Text(segment.displayName)
                        .font(.custom(RootedFont.sans, size: 18).weight(.semibold))
                        .foregroundStyle(Color(hex: 0xF7EEE2))
                    Text(segment.tagline)
                        .font(.custom(RootedFont.sans, size: 13))
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.55))
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 8)
                indicator
            }
            .padding(EdgeInsets(top: 22, leading: 20, bottom: 22, trailing: 20))
            .frame(maxWidth: .infinity)
            .background { cardBackground }
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(selected ? Color(hex: 0xE9A94E) : Color(hex: 0xF5EADB, alpha: 0.09), lineWidth: 1.5)
            )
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

    private var puck: some View {
        ZStack {
            Circle().fill(selected ? AnyShapeStyle(LinearGradient.goldButton)
                                   : AnyShapeStyle(Color(hex: 0xF5EADB, alpha: 0.08)))
            glyph
        }
        .frame(width: 48, height: 48)
    }

    @ViewBuilder private var glyph: some View {
        let color = selected ? Color(hex: 0x241209) : Color(hex: 0xF5EADB, alpha: 0.65)
        switch segment {
        case .blackWomen:
            Circle().stroke(color, lineWidth: 2.5).frame(width: 16, height: 16)
        case .blackMen:
            RoundedRectangle(cornerRadius: 2, style: .continuous)
                .fill(color).frame(width: 14, height: 14).rotationEffect(.degrees(45))
        case .all:
            HStack(spacing: 3) {
                Circle().fill(color).frame(width: 9, height: 9)
                RoundedRectangle(cornerRadius: 1.5, style: .continuous)
                    .fill(color).frame(width: 9, height: 9).rotationEffect(.degrees(45))
            }
        }
    }

    private var indicator: some View {
        ZStack {
            Circle()
                .fill(selected ? Color(hex: 0xE9A94E) : Color.clear)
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
    StatefulIdentityPreview().preferredColorScheme(.dark)
}

private struct StatefulIdentityPreview: View {
    @State private var sel: IdentitySegment? = .blackWomen
    var body: some View { IdentitySelectView(selection: $sel, onBack: {}, onContinue: {}) }
}
