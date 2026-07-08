import SwiftUI
import SwiftData

/// The Settings tab (screen 1n) — edit identity / themes / faith / daily time and pick the app
/// background theme. Transparent over the shared `HomeBackground`; chrome uses `RootedSurface`
/// so it reads under every background theme (incl. Cream/light).
struct SettingsView: View {
    @Environment(\.colorScheme) private var scheme
    @Environment(\.modelContext) private var context
    @Query private var profiles: [UserProfile]
    @Query private var affirmations: [Affirmation]

    @State private var editingIdentity = false
    @State private var editingThemes = false
    @State private var editingTime = false
    @State private var sharing = false

    var body: some View {
        let s = RootedSurface.forScheme(scheme)
        ScrollView(showsIndicators: false) {
            if let profile = profiles.first {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Settings")
                        .font(RootedFont.screenTitle)
                        .foregroundStyle(s.heroText)
                        .padding(.bottom, 2)

                    youSection(profile, s)
                    dailyRhythmSection(profile, s)
                    lookFeelSection(profile, s)
                    rootedPlusSection(s)
                }
                .padding(.horizontal, 24)
                .padding(.top, 8)
                .padding(.bottom, 40)
                .frame(maxWidth: .infinity, alignment: .leading)
                .sheet(isPresented: $editingIdentity) {
                    IdentityPickerSheet(current: profile.identitySegment) { seg in
                        profile.identitySegment = seg; persist(profile)
                    }
                    .presentationDetents([.height(340)])
                }
                .sheet(isPresented: $editingThemes) {
                    ThemePickerSheet(current: Set(profile.selectedThemeKeys)) { keys in
                        profile.selectedThemeKeys = Array(keys); persist(profile)
                    }
                }
                .sheet(isPresented: $editingTime) {
                    TimePickerSheet(hour: profile.dailyHour, minute: profile.dailyMinute) { h, m in
                        profile.dailyHour = h; profile.dailyMinute = m; persist(profile)
                    }
                    .presentationDetents([.height(380)])
                }
                .sheet(isPresented: $sharing) {
                    ShareSheet(items: ["Rooted — daily affirmations that actually sound like us. 🌱"])
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }

    // MARK: Persist

    private func persist(_ profile: UserProfile) {
        try? context.save()
        WidgetSync.refresh(for: profile, affirmations: affirmations)
    }

    private func faithBinding(_ profile: UserProfile) -> Binding<Bool> {
        Binding(get: { profile.faithEnabled }, set: { profile.faithEnabled = $0; persist(profile) })
    }

    // MARK: Sections

    private func youSection(_ profile: UserProfile, _ s: RootedSurface) -> some View {
        section("You") {
            Button { editingIdentity = true } label: {
                row {
                    Text("Affirmations for").font(rowFont).foregroundStyle(s.heroText)
                    Spacer()
                    Text(profile.identitySegment.displayName)
                        .font(.custom(RootedFont.sans, size: 14)).foregroundStyle(s.hint)
                    chevron(s)
                }
            }
            .buttonStyle(.plain)

            divider
            themesRow(profile, s)
            divider
            row {
                Text("Faith-based affirmations").font(rowFont).foregroundStyle(s.heroText)
                Spacer()
                Toggle("", isOn: faithBinding(profile)).labelsHidden().tint(Color(hex: 0x3E8E6E))
            }
        }
    }

    private func themesRow(_ profile: UserProfile, _ s: RootedSurface) -> some View {
        VStack(alignment: .leading, spacing: 11) {
            HStack {
                Text("Active themes").font(rowFont).foregroundStyle(s.heroText)
                Spacer()
                Button("Edit") { editingThemes = true }
                    .font(.custom(RootedFont.sans, size: 13).weight(.semibold))
                    .foregroundStyle(Color(hex: 0xE9A94E))
            }
            themeChips(profile)
        }
        .padding(.horizontal, 18).padding(.vertical, 15)
    }

    private func themeChips(_ profile: UserProfile) -> some View {
        let keys = profile.selectedThemeKeys
        let shown = Array(keys.prefix(4))
        let extra = keys.count - shown.count
        return ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 7) {
                if keys.isEmpty {
                    chip("None selected", selected: false)
                } else {
                    ForEach(shown, id: \.self) { chip(ThemeCatalog.title(for: $0), selected: true) }
                    if extra > 0 { chip("+ \(extra) more", selected: false) }
                }
            }
        }
    }

    private func dailyRhythmSection(_ profile: UserProfile, _ s: RootedSurface) -> some View {
        section("Daily rhythm") {
            Button { editingTime = true } label: {
                row {
                    Text("Daily reminder").font(rowFont).foregroundStyle(s.heroText)
                    Spacer()
                    Text(timeString(profile))
                        .font(.custom(RootedFont.sans, size: 14).weight(.semibold))
                        .foregroundStyle(s.heroText)
                        .padding(.horizontal, 11).padding(.vertical, 5)
                        .background(Color(hex: 0xF5EADB, alpha: 0.08))
                        .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
                    chevron(s)
                }
            }
            .buttonStyle(.plain)
        }
    }

    private func lookFeelSection(_ profile: UserProfile, _ s: RootedSurface) -> some View {
        section("Look & feel") {
            VStack(alignment: .leading, spacing: 12) {
                Text("Background theme").font(rowFont).foregroundStyle(s.heroText)
                HStack(spacing: 12) {
                    ForEach(AppBackground.allCases) { bg in
                        Button { profile.backgroundStyle = bg; persist(profile) } label: {
                            bg.swatch
                                .frame(width: 44, height: 44)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(profile.backgroundStyle == bg ? Color(hex: 0xE9A94E) : .clear, lineWidth: 2.5))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.horizontal, 18).padding(.vertical, 15)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func rootedPlusSection(_ s: RootedSurface) -> some View {
        section("Rooted+") {
            row {
                Text("Rooted+").font(rowFont).foregroundStyle(s.heroText)
                Spacer()
                Text("Coming soon")
                    .font(.custom(RootedFont.sans, size: 12).weight(.semibold))
                    .foregroundStyle(s.hint)
                    .padding(.horizontal, 10).padding(.vertical, 4)
                    .background(Color(hex: 0xF5EADB, alpha: 0.06))
                    .clipShape(Capsule())
            }
            divider
            Button { sharing = true } label: {
                row {
                    Text("Share Rooted with somebody").font(rowFont).foregroundStyle(s.heroText)
                    Spacer()
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 15)).foregroundStyle(Color(hex: 0xE9A94E))
                }
            }
            .buttonStyle(.plain)
        }
    }

    // MARK: Building blocks

    private var rowFont: Font { .custom(RootedFont.sans, size: 15) }

    private func section<C: View>(_ title: String, @ViewBuilder _ content: () -> C) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title.uppercased())
                .font(.custom(RootedFont.sans, size: 11).weight(.semibold)).tracking(1.54)
                .foregroundStyle(Color(hex: 0xE9A94E, alpha: 0.75))
                .padding(.horizontal, 4)
            VStack(spacing: 0) { content() }
                .background(cardFill)
                .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(cardStroke, lineWidth: 1))
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
    }

    private func row<C: View>(@ViewBuilder _ content: () -> C) -> some View {
        HStack(spacing: 10) { content() }
            .padding(.horizontal, 18).padding(.vertical, 15)
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
    }

    private var divider: some View {
        Rectangle().fill(rowDividerColor).frame(height: 1)
    }

    private func chevron(_ s: RootedSurface) -> some View {
        Image(systemName: "chevron.right")
            .font(.system(size: 13, weight: .semibold))
            .foregroundStyle(s.hint.opacity(0.7))
    }

    private func chip(_ title: String, selected: Bool) -> some View {
        let fg: Color = selected ? Color(hex: 0xF2C069)
            : (scheme == .light ? Color(hex: 0x6E2E1B, alpha: 0.6) : Color(hex: 0xF5EADB, alpha: 0.6))
        return Text(title)
            .font(.custom(RootedFont.sans, size: 12).weight(selected ? .semibold : .regular))
            .foregroundStyle(fg)
            .padding(.horizontal, 12).padding(.vertical, 7)
            .background(selected ? Color(hex: 0xE9A94E, alpha: 0.15) : Color(hex: 0xF5EADB, alpha: 0.06))
            .overlay(Capsule().stroke(selected ? Color(hex: 0xE9A94E, alpha: 0.6) : Color(hex: 0xF5EADB, alpha: 0.14), lineWidth: 1))
            .clipShape(Capsule())
    }

    private func timeString(_ profile: UserProfile) -> String {
        let date = Calendar.current.date(bySettingHour: profile.dailyHour, minute: profile.dailyMinute, second: 0, of: Date()) ?? Date()
        return date.formatted(date: .omitted, time: .shortened)
    }

    private var cardFill: Color {
        scheme == .light ? Color(hex: 0xFFFCF6, alpha: 0.72) : Color(hex: 0x2A1B15)
    }
    private var cardStroke: Color {
        scheme == .light ? Color(hex: 0x6E2E1B, alpha: 0.12) : Color(hex: 0xF5EADB, alpha: 0.08)
    }
    private var rowDividerColor: Color {
        scheme == .light ? Color(hex: 0x6E2E1B, alpha: 0.10) : Color(hex: 0xF5EADB, alpha: 0.07)
    }
}

#Preview {
    ZStack {
        HomeBackground(background: .dusk).ignoresSafeArea()
        SettingsView()
    }
    .preferredColorScheme(.dark)
    .modelContainer(PreviewData.container)
}
