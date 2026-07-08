import SwiftUI
import SwiftData

/// Screen 1a — the living design-system reference: every token + component in one scroll.
/// Temporary app root until Home ships (Jul 10). Also carries a live "Engine · today" card so
/// the content engine (Jul 9) is verifiable before Home exists.
struct DesignSystemPreview: View {
    @Query private var affirmations: [Affirmation]
    @Query private var profiles: [UserProfile]

    @State private var seg = 0
    @State private var picks: Set<String> = ["Black Joy & Rest", "Confidence"]

    private let swatches: [(String, Color)] = [
        ("Umber", RootedColor.umber),         ("Aubergine", RootedColor.aubergine),
        ("Surface", RootedColor.surface),     ("Shea", RootedColor.shea),
        ("Golden Hour", RootedColor.goldenHour), ("Terracotta", RootedColor.terracotta),
        ("Warm Coral", RootedColor.warmCoral), ("Emerald", RootedColor.emerald),
    ]
    private let themes = [
        "Black Joy & Rest", "Confidence", "Healing", "Ancestry & Legacy",
        "Black Love", "Career & the Only-One", "Money & Ambition", "Faith",
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 30) {
                header
                section("Engine · today") { todayCard }
                section("Color tokens") { swatchGrid }
                section("Gradients") { gradientRow }
                section("Type scale") { typeStack }
                section("Components") { components }
            }
            .padding(24)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(RootedColor.page.ignoresSafeArea())
    }

    /// Live proof of the content engine: today's affirmation, chosen deterministically from the
    /// seeded library for the default profile.
    @ViewBuilder private var todayCard: some View {
        if let profile = profiles.first,
           let a = ContentEngine.affirmationOfTheDay(from: affirmations, for: profile) {
            AffirmationCard(eyebrow: ThemeCatalog.title(for: a.themeKey), text: a.text)
        } else {
            AffirmationCard(eyebrow: "Engine",
                            text: "No affirmations yet — run the app so the library seeds.")
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("rooted")
                .font(.custom(RootedFont.sans, size: 15).weight(.semibold))
                .foregroundStyle(RootedColor.goldenHour)
            Text("Design system · v1")
                .font(RootedFont.title)
                .foregroundStyle(RootedColor.shea)
        }
    }

    @ViewBuilder
    private func section<Content: View>(_ title: String, @ViewBuilder _ content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(title).rootedLabelStyle()
            content()
        }
    }

    private var swatchGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 2), spacing: 12) {
            ForEach(swatches, id: \.0) { name, color in
                HStack(spacing: 10) {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(color)
                        .frame(width: 40, height: 40)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(RootedColor.hairline))
                    Text(name).font(RootedFont.secondary).foregroundStyle(RootedColor.sheaDim)
                    Spacer(minLength: 0)
                }
            }
        }
    }

    private var gradientRow: some View {
        HStack(spacing: 12) {
            ForEach(RootedGradient.allCases, id: \.self) { g in
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(Color.clear)
                    .background(g.background)
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    .frame(height: 96)
                    .overlay(alignment: .bottomLeading) {
                        Text(g.rawValue)
                            .font(.custom(RootedFont.sans, size: 11).weight(.medium))
                            .foregroundStyle(RootedColor.shea)
                            .padding(8)
                    }
            }
        }
    }

    private var typeStack: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Your softness is not weakness.")
                .font(RootedFont.affirmation()).foregroundStyle(RootedColor.shea)
            Text("Screen title").font(RootedFont.title).foregroundStyle(RootedColor.shea)
            Text("Body — DM Sans regular 17").font(RootedFont.body).foregroundStyle(RootedColor.sheaDim)
            Text("Secondary — 15 at 60%").font(RootedFont.secondary).foregroundStyle(RootedColor.secondaryText)
            Text("Label / theme tag").rootedLabelStyle()
        }
    }

    private var components: some View {
        VStack(alignment: .leading, spacing: 16) {
            PrimaryButton(title: "Get started")
            SecondaryButton(title: "Already rooted? Sign in")
            SegmentedToggle(options: ["Daily", "Saved", "All"], selection: $seg)
            chips
            AffirmationCard(
                eyebrow: "Black Joy & Rest",
                text: "You don\u{2019}t have to earn your rest. You already deserve it."
            )
        }
    }

    private var chips: some View {
        FlowLayout(spacing: 8, rowSpacing: 8) {
            ForEach(themes, id: \.self) { theme in
                Chip(title: theme, isSelected: picks.contains(theme)) {
                    if picks.contains(theme) { picks.remove(theme) } else { picks.insert(theme) }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview("Dark") {
    DesignSystemPreview()
        .preferredColorScheme(.dark)
        .modelContainer(PreviewData.container)
}

#Preview("Light") {
    DesignSystemPreview()
        .preferredColorScheme(.light)
        .modelContainer(PreviewData.container)
}
