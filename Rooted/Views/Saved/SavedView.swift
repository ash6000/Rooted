import SwiftUI
import SwiftData

/// The "Saved" tab (screen 1m) — a filterable 2-column grid of saved affirmations.
/// Transparent over the shell's shared background.
struct SavedView: View {
    var onShare: (String, String) -> Void = { _, _ in }
    @Environment(\.colorScheme) private var scheme
    @Environment(\.modelContext) private var context
    @Query(sort: \SavedAffirmation.dateSaved, order: .reverse) private var saved: [SavedAffirmation]
    @State private var filterKey: String? = nil

    var body: some View {
        let s = RootedSurface.forScheme(scheme)
        VStack(alignment: .leading, spacing: 0) {
            Text("Saved")
                .font(RootedFont.screenTitle)
                .foregroundStyle(s.heroText)
                .padding(.bottom, saved.isEmpty ? 0 : 16)

            if saved.isEmpty {
                emptyState(s)
            } else {
                chips
                grid
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .padding(.horizontal, 24)
        .padding(.top, 8)
    }

    private var presentKeys: [String] {
        let keys = Set(saved.map(\.themeKey))
        return ThemeCatalog.allKeys.filter { keys.contains($0) }
    }

    private var filtered: [SavedAffirmation] {
        guard let filterKey else { return saved }
        return saved.filter { $0.themeKey == filterKey }
    }

    private var chips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FilterChip(title: "All · \(saved.count)", selected: filterKey == nil) { filterKey = nil }
                ForEach(presentKeys, id: \.self) { key in
                    FilterChip(title: ThemeCatalog.title(for: key), selected: filterKey == key) { filterKey = key }
                }
            }
            .padding(.vertical, 2)
        }
        .padding(.bottom, 16)
    }

    private var grid: some View {
        ScrollView {
            LazyVGrid(
                columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)],
                spacing: 12
            ) {
                ForEach(filtered) { item in
                    SavedCard(item: item, onUnsave: { unsave(item) },
                          onShare: { onShare(item.text, item.themeKey) })
                }
            }
            .padding(.bottom, 8)
        }
        .scrollIndicators(.hidden)
    }

    private func emptyState(_ s: RootedSurface) -> some View {
        VStack(spacing: 10) {
            Image(systemName: "bookmark")
                .font(.system(size: 34, weight: .light))
                .foregroundStyle(s.tabActive)
            Text("Nothing saved yet")
                .font(RootedFont.title)
                .foregroundStyle(s.heroText)
            Text("Tap the bookmark on any word to keep it here.")
                .font(RootedFont.secondary)
                .foregroundStyle(s.hint)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func unsave(_ item: SavedAffirmation) {
        context.delete(item)
        try? context.save()
    }
}

#Preview {
    ZStack {
        HomeBackground(background: .dusk).ignoresSafeArea()
        SavedView()
    }
    .preferredColorScheme(.dark)
    .modelContainer(PreviewData.container)
}
