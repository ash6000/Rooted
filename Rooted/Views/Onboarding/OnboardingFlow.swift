import SwiftUI
import SwiftData

enum OnboardingStep: Hashable {
    case identity, themes, faith, time, notifications
}

/// The onboarding coordinator: Welcome → Identity → Themes → Faith → Time → Notifications.
/// Selections are held here and committed atomically on completion (backing out mid-flow leaves
/// the profile untouched).
struct OnboardingFlow: View {
    @Environment(\.modelContext) private var context
    @Query private var profiles: [UserProfile]

    @State private var path: [OnboardingStep] = []
    @State private var identity: IdentitySegment?
    @State private var themes: Set<String> = []
    @State private var faithEnabled = true   // "Yes, include faith" pre-selected (matches design)
    @State private var wakeTime: Date = Calendar.current.date(bySettingHour: 8, minute: 0, second: 0, of: Date()) ?? Date()

    var body: some View {
        NavigationStack(path: $path) {
            WelcomeView(onContinue: { path.append(.identity) })
                .navigationDestination(for: OnboardingStep.self) { step in
                    switch step {
                    case .identity:
                        IdentitySelectView(selection: $identity,
                                           onBack: { path.removeLast() },
                                           onContinue: { path.append(.themes) })
                    case .themes:
                        ThemeSelectView(selection: $themes,
                                        onBack: { path.removeLast() },
                                        onContinue: { path.append(.faith) })
                    case .faith:
                        FaithToggleView(faithEnabled: $faithEnabled,
                                        onBack: { path.removeLast() },
                                        onContinue: { path.append(.time) })
                    case .time:
                        TimePickerView(time: $wakeTime,
                                       onBack: { path.removeLast() },
                                       onContinue: { path.append(.notifications) })
                    case .notifications:
                        NotificationPrimerView(time: wakeTime,
                                               onBack: { path.removeLast() },
                                               onFinish: { complete() })
                    }
                }
        }
        .preferredColorScheme(.dark)
    }

    private func complete() {
        guard let profile = profiles.first else { return }
        if let identity { profile.identitySegment = identity }
        profile.selectedThemeKeys = themes.isEmpty ? ThemeCatalog.allKeys : Array(themes)
        profile.faithEnabled = faithEnabled
        let comps = Calendar.current.dateComponents([.hour, .minute], from: wakeTime)
        profile.dailyHour = comps.hour ?? 8
        profile.dailyMinute = comps.minute ?? 0
        profile.hasOnboarded = true
        try? context.save()
    }
}

#Preview {
    OnboardingFlow().modelContainer(PreviewData.container)
}
