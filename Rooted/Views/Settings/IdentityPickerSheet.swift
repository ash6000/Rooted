import SwiftUI

/// Settings editor — change the identity segment. Reports the pick via `onSelect`.
struct IdentityPickerSheet: View {
    let current: IdentitySegment
    var onSelect: (IdentitySegment) -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        let s = RootedSurface.forScheme(scheme)
        VStack(alignment: .leading, spacing: 14) {
            Text("Who\u{2019}s this for?")
                .font(RootedFont.title).foregroundStyle(s.heroText)
                .padding(.top, 8)
            ForEach(IdentitySegment.allCases, id: \.self) { seg in
                Button { onSelect(seg); dismiss() } label: {
                    HStack(spacing: 12) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(seg.displayName)
                                .font(.custom(RootedFont.sans, size: 16).weight(.semibold))
                                .foregroundStyle(s.heroText)
                            Text(seg.tagline)
                                .font(.custom(RootedFont.sans, size: 13)).foregroundStyle(s.hint)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        Spacer(minLength: 8)
                        Image(systemName: seg == current ? "checkmark.circle.fill" : "circle")
                            .font(.system(size: 20))
                            .foregroundStyle(seg == current ? Color(hex: 0xE9A94E) : s.hint.opacity(0.5))
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(seg == current ? Color(hex: 0xE9A94E, alpha: 0.12) : Color(hex: 0xF5EADB, alpha: 0.05))
                    .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(seg == current ? Color(hex: 0xE9A94E) : Color(hex: 0xF5EADB, alpha: 0.10), lineWidth: 1.5))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
            Spacer(minLength: 0)
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background((scheme == .light ? Color(hex: 0xF7EEE2) : Color(hex: 0x1B120E)).ignoresSafeArea())
    }
}
