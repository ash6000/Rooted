import SwiftUI

/// Pill chip — screen 1a. Default and selected (gold) states; r999; optional leading check.
/// default: fill .07 / stroke .15 / Shea text 14.
/// selected: fill gold .16 / stroke gold / #F2C069 text 14/600 + leading checkmark.
struct Chip: View {
    let title: String
    var isSelected: Bool = false
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if isSelected {
                    Image(systemName: "checkmark")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(RootedColor.goldenHourHi)
                }
                Text(title)
                    .font(.custom(RootedFont.sans, size: 14).weight(isSelected ? .semibold : .regular))
                    .foregroundStyle(isSelected ? RootedColor.goldenHourHi : RootedColor.sheaDim)
                    .lineLimit(1)
                    .fixedSize(horizontal: true, vertical: false)
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 16)
            .background(isSelected ? RootedColor.goldFill : RootedColor.softFill)
            .overlay(
                Capsule().stroke(isSelected ? RootedColor.goldenHour : RootedColor.chipStroke, lineWidth: 1)
            )
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    HStack {
        Chip(title: "Confidence")
        Chip(title: "Healing", isSelected: true)
    }
    .padding(24)
    .background(RootedColor.page)
}
