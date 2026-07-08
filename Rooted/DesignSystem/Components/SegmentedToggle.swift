import SwiftUI

/// Segmented control — screen 1a (Daily / Saved / All).
/// track h44 · r22 · fill .07 · pad 4 · active segment r18 fill #F7EEE2 text #1B120E 14/600.
struct SegmentedToggle: View {
    let options: [String]
    @Binding var selection: Int

    var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(options.enumerated()), id: \.offset) { i, option in
                let active = i == selection
                Text(option)
                    .font(.custom(RootedFont.sans, size: 14).weight(active ? .semibold : .regular))
                    .foregroundStyle(active ? RootedColor.umber : RootedColor.secondaryText)
                    .frame(maxWidth: .infinity)
                    .frame(height: 36)
                    .background(active ? RootedColor.shea : Color.clear)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .contentShape(Rectangle())
                    .onTapGesture { selection = i }
            }
        }
        .padding(4)
        .frame(height: 44)
        .background(RootedColor.softFill)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    }
}

#Preview {
    StatefulPreview()
        .padding(24)
        .background(RootedColor.page)
}

private struct StatefulPreview: View {
    @State private var sel = 0
    var body: some View { SegmentedToggle(options: ["Daily", "Saved", "All"], selection: $sel) }
}
