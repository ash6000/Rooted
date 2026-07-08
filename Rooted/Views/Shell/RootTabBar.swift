import SwiftUI

/// The four app tabs (screens 1i/1m/1l/1n bottom bar).
enum RootTab: CaseIterable {
    case today, saved, widgets, settings

    var title: String {
        switch self {
        case .today:    "Today"
        case .saved:    "Saved"
        case .widgets:  "Widgets"
        case .settings: "Settings"
        }
    }

    var icon: String {
        switch self {
        case .today:    "diamond.fill"
        case .saved:    "bookmark"
        case .widgets:  "square.grid.2x2"
        case .settings: "slider.horizontal.3"
        }
    }
}

/// Floating glass tab bar (custom, adaptive). Blurred translucent pill + full border, no
/// highlight behind the active item — accent color + bold label only.
struct RootTabBar: View {
    @Binding var selection: RootTab
    let surface: RootedSurface

    var body: some View {
        HStack(spacing: 0) {
            ForEach(RootTab.allCases, id: \.self) { tab in
                let active = tab == selection
                VStack(spacing: 3) {
                    Image(systemName: tab.icon)
                        .font(.system(size: 18, weight: active ? .semibold : .regular))
                    Text(tab.title)
                        .font(.custom(RootedFont.sans, size: 10).weight(active ? .bold : .regular))
                }
                .foregroundStyle(active ? surface.tabActive : surface.tabInactive)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
                .onTapGesture { selection = tab }
            }
        }
        .padding(.horizontal, 18)
        .frame(height: 64)
        .background {
            Capsule()
                .fill(.ultraThinMaterial)
                .overlay(Capsule().fill(surface.tabBarFill))
        }
        .overlay(Capsule().stroke(surface.tabBarStroke, lineWidth: 1))
        .clipShape(Capsule())
        .padding(.horizontal, 16)
        .padding(.bottom, 6)
    }
}
