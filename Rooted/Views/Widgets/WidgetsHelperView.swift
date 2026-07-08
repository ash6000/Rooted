import SwiftUI

/// The "Widgets" tab (screen 1l) — teaches how to add the Rooted widgets to the Home Screen,
/// with a preview of the styles and the three add-a-widget steps.
struct WidgetsHelperView: View {
    @Environment(\.colorScheme) private var scheme
    private var surface: RootedSurface { .forScheme(scheme) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 26) {
                header
                showcase
                searchMock
                steps
            }
            .padding(.horizontal, 24)
            .padding(.top, 8)
            .padding(.bottom, 28)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    // MARK: Header

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Take us to your Home Screen")
                .font(RootedFont.screenTitle)
                .foregroundStyle(surface.heroText)
                .fixedSize(horizontal: false, vertical: true)
            Text("Your daily word, before you even open the app.")
                .font(RootedFont.body)
                .foregroundStyle(surface.hint)
        }
    }

    // MARK: Showcase (mini widget previews)

    private var showcase: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 14) {
                miniHome(dark: true,  label: "Gradient")
                miniHome(dark: false, label: "Minimal")
                miniLock(label: "Lock Screen")
            }
            .padding(.vertical, 2)
        }
    }

    private func miniHome(dark: Bool, label: String) -> some View {
        let textColor    = dark ? Color(hex: 0xF9F1E4) : Color(hex: 0x33200F)
        let eyebrowColor = dark ? Color(hex: 0xF2C069) : Color(hex: 0xA0522D)
        let diamondColor = dark ? Color(hex: 0xE9A94E) : Color(hex: 0xC4643B)
        let wordmark     = dark ? Color(hex: 0xF5EADB, alpha: 0.55) : Color(hex: 0x33200F, alpha: 0.50)

        return VStack(spacing: 8) {
            grabber
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 5) {
                    diamond(5, diamondColor)
                    Text("TODAY")
                        .font(.custom(RootedFont.sans, size: 7).weight(.bold)).tracking(1)
                        .foregroundStyle(eyebrowColor)
                }
                Spacer(minLength: 6)
                Text("You don\u{2019}t have to earn your rest.")
                    .font(.custom(RootedFont.serif, size: 11).weight(.medium))
                    .foregroundStyle(textColor)
                    .lineLimit(3)
                Spacer(minLength: 4)
                Text("rooted")
                    .font(.custom(RootedFont.serif, size: 8)).italic()
                    .foregroundStyle(wordmark)
            }
            .padding(12)
            .frame(width: 116, height: 116, alignment: .topLeading)
            .background {
                if dark { duskGradient } else { Color(hex: 0xF7EEE2) }
            }
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(RootedColor.hairline, lineWidth: 1))
            caption(label)
        }
    }

    private func miniLock(label: String) -> some View {
        VStack(spacing: 8) {
            grabber
            VStack(alignment: .leading, spacing: 3) {
                Text("ROOTED · TODAY")
                    .font(.custom(RootedFont.sans, size: 7).weight(.semibold)).tracking(0.6)
                    .foregroundStyle(Color(hex: 0xF5EADB, alpha: 0.70))
                Text("You come from people who survived far worse.")
                    .font(.custom(RootedFont.serif, size: 10))
                    .foregroundStyle(Color(hex: 0xF9F1E4))
                    .lineLimit(2)
            }
            .padding(12)
            .frame(width: 150, height: 116, alignment: .topLeading)
            .background(Color(hex: 0x241713))
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(RootedColor.hairline, lineWidth: 1))
            caption(label)
        }
    }

    private var duskGradient: some View {
        LinearGradient.css(170, [
            .init(color: Color(hex: 0x38222F), location: 0),
            .init(color: Color(hex: 0x2A1712), location: 0.55),
            .init(color: Color(hex: 0x1B120E), location: 1),
        ])
    }

    private var grabber: some View {
        Capsule().fill(surface.hint).frame(width: 34, height: 5)
    }

    private func caption(_ text: String) -> some View {
        Text(text).font(RootedFont.secondary).foregroundStyle(surface.hint)
    }

    private func diamond(_ size: CGFloat, _ color: Color) -> some View {
        RoundedRectangle(cornerRadius: 1, style: .continuous)
            .fill(color).frame(width: size, height: size).rotationEffect(.degrees(45))
    }

    // MARK: "Search Rooted" mock (illustrates step 2)

    private var searchMock: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 13, style: .continuous)
                    .fill(LinearGradient.goldButton)
                    .frame(width: 52, height: 52)
                diamond(14, RootedColor.onGold)
            }
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass").font(.system(size: 13)).foregroundStyle(surface.hint)
                Text("Rooted").font(RootedFont.body).foregroundStyle(surface.heroText)
                Spacer()
            }
            .padding(.horizontal, 14)
            .frame(height: 44)
            .background(surface.tagFill)
            .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(surface.tagStroke, lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
    }

    // MARK: Steps

    private var steps: some View {
        VStack(alignment: .leading, spacing: 14) {
            step(1, "Press and hold your Home Screen")
            step(2, "Tap Edit \u{2192} Add Widget, then search \u{201C}Rooted\u{201D}")
            step(3, "Pick your style \u{2014} done")
        }
    }

    private func step(_ number: Int, _ text: String) -> some View {
        HStack(spacing: 12) {
            Text("\(number)")
                .font(.custom(RootedFont.sans, size: 13).weight(.bold))
                .foregroundStyle(RootedColor.onGold)
                .frame(width: 26, height: 26)
                .background(Circle().fill(RootedColor.goldenHour))
            Text(text)
                .font(RootedFont.body)
                .foregroundStyle(surface.heroText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

#Preview {
    ZStack {
        HomeBackground(background: .dusk).ignoresSafeArea()
        WidgetsHelperView()
    }
    .preferredColorScheme(.dark)
}
