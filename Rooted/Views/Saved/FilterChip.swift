import SwiftUI

/// Saved-screen filter pill (screen 1m): solid high-contrast fill when selected (no checkmark),
/// soft translucent otherwise. Adaptive light/dark.
struct FilterChip: View {
    let title: String
    let selected: Bool
    var action: () -> Void = {}
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        let light = scheme == .light
        let selectedFill = light ? Color(hex: 0x33200F) : Color(hex: 0xF7EEE2)
        let selectedText = light ? Color(hex: 0xF7EEE2) : Color(hex: 0x1B120E)
        let fill = light ? Color(hex: 0x6E2E1B).opacity(0.07) : Color(hex: 0xF5EADB).opacity(0.07)
        let stroke = light ? Color(hex: 0x6E2E1B).opacity(0.15) : Color(hex: 0xF5EADB).opacity(0.13)
        let text = light ? Color(hex: 0x5C3421) : Color(hex: 0xF5EADB)

        Button(action: action) {
            Text(title)
                .font(.custom(RootedFont.sans, size: 13).weight(selected ? .semibold : .regular))
                .foregroundStyle(selected ? selectedText : text)
                .padding(.vertical, 8)
                .padding(.horizontal, 14)
                .background(selected ? selectedFill : fill)
                .overlay(Capsule().stroke(selected ? Color.clear : stroke, lineWidth: 1))
                .clipShape(Capsule())
                .fixedSize(horizontal: true, vertical: false)
        }
        .buttonStyle(.plain)
    }
}
