import SwiftUI

/// Minimal placeholder for tabs not yet built (Saved → Jul 11, Widgets → Jul 16, Settings → Jul 24).
struct PlaceholderTab: View {
    let tab: RootTab
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        let s = RootedSurface.forScheme(scheme)
        VStack(spacing: 12) {
            Image(systemName: tab.icon)
                .font(.system(size: 34, weight: .light))
                .foregroundStyle(s.tabActive)
            Text(tab.title)
                .font(RootedFont.title)
                .foregroundStyle(s.heroText)
            Text("Coming soon")
                .font(RootedFont.secondary)
                .foregroundStyle(s.hint)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
