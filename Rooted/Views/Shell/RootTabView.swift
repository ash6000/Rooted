import SwiftUI
import SwiftData

/// The app shell: a shared adaptive background + the selected tab's content + the floating
/// glass tab bar. Only "Today" (Home) is real for now; the rest are placeholders.
struct RootTabView: View {
    @Environment(\.colorScheme) private var scheme
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.modelContext) private var context
    @Query private var profiles: [UserProfile]
    @Query private var affirmations: [Affirmation]
    @State private var selection: RootTab = .today
    @State private var shareTarget: SharePayload?

    var body: some View {
        let bg = profiles.first?.backgroundStyle ?? .dusk
        return ZStack {
            HomeBackground(background: bg).ignoresSafeArea()
            content
        }
        .safeAreaInset(edge: .bottom) {
            RootTabBar(selection: $selection, surface: .forScheme(bg.colorScheme))
        }
        .preferredColorScheme(bg.colorScheme)   // the Background theme drives light/dark
        .task { syncWidgets() }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { syncWidgets() }
        }
        .onOpenURL { handleDeepLink($0) }
        .fullScreenCover(item: $shareTarget) { ShareComposerView(payload: $0) }
    }

    private func presentShare(_ text: String, _ themeKey: String) {
        shareTarget = SharePayload(text: text, themeKey: themeKey)
    }

    private func syncWidgets() {
        guard let profile = profiles.first else { return }
        WidgetSync.refresh(for: profile, affirmations: affirmations)
    }

    /// Handles `rooted://` deep links from the large widget's Save/Share pills.
    private func handleDeepLink(_ url: URL) {
        switch url.host {
        case "save":
            guard let profile = profiles.first,
                  let today = ContentEngine.affirmationOfTheDay(from: affirmations, for: profile) else { return }
            context.insert(SavedAffirmation(today))   // @Attribute(.unique) affirmationID de-dupes
            try? context.save()
            selection = .saved
        case "share":
            guard let profile = profiles.first,
                  let today = ContentEngine.affirmationOfTheDay(from: affirmations, for: profile) else { return }
            presentShare(today.text, today.themeKey)
        default:
            break
        }
    }

    @ViewBuilder private var content: some View {
        switch selection {
        case .today:    FeedView(onShare: presentShare)
        case .saved:    SavedView(onShare: presentShare)
        case .widgets:  WidgetsHelperView()
        case .settings: SettingsView()
        }
    }
}

#Preview {
    RootTabView().modelContainer(PreviewData.container)
}
