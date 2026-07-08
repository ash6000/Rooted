import SwiftUI

/// Onboarding 03 · Themes select (screen 1d).
struct ThemeSelectView: View {
    @Binding var selection: Set<String>
    var onBack: () -> Void
    var onContinue: () -> Void

    private let columns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    var body: some View {
        ZStack {
            OnboardingBackground()
            VStack(alignment: .leading, spacing: 0) {
                OnboardingHeader(step: 2, onBack: onBack)
                VStack(alignment: .leading, spacing: 10) {
                    Text("What do you want more of?")
                        .font(.custom(RootedFont.serif, size: 32).weight(.semibold))
                        .foregroundStyle(Color(hex: 0xF7EEE2))
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Pick as many as you like.")
                        .font(.custom(RootedFont.sans, size: 15))
                        .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.6))
                }
                .padding(.top, 36)

                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: columns, spacing: 12) {
                        ForEach(ThemeCatalog.all) { theme in
                            ThemeChipCard(theme: theme, selected: selection.contains(theme.key)) {
                                if selection.contains(theme.key) { selection.remove(theme.key) }
                                else { selection.insert(theme.key) }
                            }
                        }
                    }
                    .padding(.top, 28)
                    .padding(.bottom, 8)
                }

                PrimaryButton(title: selection.isEmpty ? "Continue" : "Continue · \(selection.count) picked",
                              action: onContinue)
                    .disabled(selection.isEmpty)
                    .opacity(selection.isEmpty ? 0.5 : 1)
                    .padding(.top, 8)
            }
            .padding(.horizontal, 24)
            .padding(.top, 8)
            .padding(.bottom, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
    }
}

private struct ThemeChipCard: View {
    let theme: Theme
    let selected: Bool
    var onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: theme.iconName)
                        .font(.system(size: 15))
                        .foregroundStyle(selected ? Color(hex: 0xE9A94E) : Color(hex: 0xF5EADB, alpha: 0.7))
                    Spacer()
                    if selected {
                        Image(systemName: "checkmark").font(.system(size: 12, weight: .bold))
                            .foregroundStyle(Color(hex: 0xE9A94E))
                    }
                }
                Text(theme.title)
                    .font(.custom(RootedFont.sans, size: 15).weight(selected ? .semibold : .medium))
                    .foregroundStyle(selected ? Color(hex: 0xF2C069) : Color(hex: 0xF5EADB))
                    .lineSpacing(15 * 0.3)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(EdgeInsets(top: 18, leading: 16, bottom: 18, trailing: 16))
            .frame(maxWidth: .infinity, minHeight: 88, alignment: .topLeading)
            .background(selected ? Color(hex: 0xE9A94E, alpha: 0.15) : Color(hex: 0x2A1B15))
            .overlay(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(selected ? Color(hex: 0xE9A94E) : Color(hex: 0xF5EADB, alpha: 0.09), lineWidth: 1.5)
            )
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    StatefulThemePreview().preferredColorScheme(.dark)
}

private struct StatefulThemePreview: View {
    @State private var sel: Set<String> = ["joy_rest", "confidence", "ancestry", "only_one"]
    var body: some View { ThemeSelectView(selection: $sel, onBack: {}, onContinue: {}) }
}
