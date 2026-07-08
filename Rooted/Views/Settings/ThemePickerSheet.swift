import SwiftUI

/// Settings editor — change active themes (multi-select, ≥1). Reports the set via `onDone`.
struct ThemePickerSheet: View {
    let current: Set<String>
    var onDone: (Set<String>) -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var scheme
    @State private var selected: Set<String>

    init(current: Set<String>, onDone: @escaping (Set<String>) -> Void) {
        self.current = current
        self.onDone = onDone
        _selected = State(initialValue: current)
    }

    private let columns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    var body: some View {
        let s = RootedSurface.forScheme(scheme)
        VStack(alignment: .leading, spacing: 16) {
            Text("What do you want more of?")
                .font(RootedFont.title).foregroundStyle(s.heroText)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 8)
            ScrollView(showsIndicators: false) {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(ThemeCatalog.all) { theme in chipCard(theme, s) }
                }
                .padding(.bottom, 4)
            }
            PrimaryButton(title: selected.isEmpty ? "Pick at least one" : "Done") {
                guard !selected.isEmpty else { return }
                onDone(selected); dismiss()
            }
            .disabled(selected.isEmpty)
            .opacity(selected.isEmpty ? 0.5 : 1)
        }
        .padding(24)
        .background((scheme == .light ? Color(hex: 0xF7EEE2) : Color(hex: 0x1B120E)).ignoresSafeArea())
    }

    private func chipCard(_ theme: Theme, _ s: RootedSurface) -> some View {
        let isSel = selected.contains(theme.key)
        return Button {
            if isSel { selected.remove(theme.key) } else { selected.insert(theme.key) }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: theme.iconName)
                    .font(.system(size: 14))
                    .foregroundStyle(isSel ? Color(hex: 0xE9A94E) : s.hint)
                Text(theme.title)
                    .font(.custom(RootedFont.sans, size: 14).weight(isSel ? .semibold : .regular))
                    .foregroundStyle(isSel ? Color(hex: 0xF2C069) : s.heroText)
                    .lineLimit(2)
                Spacer(minLength: 0)
            }
            .padding(14)
            .frame(maxWidth: .infinity, minHeight: 62, alignment: .leading)
            .background(isSel ? Color(hex: 0xE9A94E, alpha: 0.15) : Color(hex: 0xF5EADB, alpha: 0.05))
            .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(isSel ? Color(hex: 0xE9A94E) : Color(hex: 0xF5EADB, alpha: 0.10), lineWidth: 1.5))
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}
