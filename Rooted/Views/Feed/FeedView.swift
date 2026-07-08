import SwiftUI
import SwiftData

/// The "Today" tab — a vertical, paging feed of affirmations (page 0 = today's word).
/// Transparent pages over the shell's shared `HomeBackground`.
struct FeedView: View {
    var onShare: (String, String) -> Void = { _, _ in }
    @Environment(\.colorScheme) private var scheme
    @Environment(\.modelContext) private var context
    @Query private var affirmations: [Affirmation]
    @Query private var profiles: [UserProfile]
    @Query private var saved: [SavedAffirmation]

    var body: some View {
        let s = RootedSurface.forScheme(scheme)
        let profile = profiles.first
        let feed = profile.map { ContentEngine.feed(from: affirmations, for: $0) } ?? []

        Group {
            if feed.isEmpty {
                Text("Your words are on the way.")
                    .font(RootedFont.affirmation(28))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(s.heroText)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(28)
            } else {
                // Size each page to the safe visible viewport so page chrome (tag, hint) always
                // sits inside the safe area — never under the notch / behind the tab bar.
                GeometryReader { geo in
                    ScrollView(.vertical) {
                        LazyVStack(spacing: 0) {
                            ForEach(Array(feed.enumerated()), id: \.element.id) { index, a in
                                AffirmationPageView(
                                    affirmation: a,
                                    surface: s,
                                    streak: index == 0 ? (profile?.streak ?? 0) : nil,
                                    showHint: index == 0,
                                    isSaved: isSaved(a),
                                    onToggleSave: { toggleSave(a) },
                                    onShare: { onShare(a.text, a.themeKey) }
                                )
                                .frame(width: geo.size.width, height: geo.size.height)
                            }
                        }
                        .scrollTargetLayout()
                    }
                    .scrollTargetBehavior(.paging)
                    .scrollIndicators(.hidden)
                }
            }
        }
        .task { registerOpen(profile) }
    }

    private func isSaved(_ a: Affirmation) -> Bool {
        saved.contains { $0.affirmationID == a.id }
    }

    private func toggleSave(_ a: Affirmation) {
        if let existing = saved.first(where: { $0.affirmationID == a.id }) {
            context.delete(existing)
        } else {
            context.insert(SavedAffirmation(a))
        }
        try? context.save()
    }

    private func registerOpen(_ profile: UserProfile?) {
        guard let profile else { return }
        let r = StreakTracker.onOpen(streak: profile.streak, lastOpened: profile.lastOpened)
        profile.streak = r.streak
        profile.lastOpened = r.lastOpened
        try? context.save()
    }
}

#Preview {
    ZStack {
        HomeBackground(background: .dusk).ignoresSafeArea()
        FeedView()
    }
    .preferredColorScheme(.dark)
    .modelContainer(PreviewData.container)
}
