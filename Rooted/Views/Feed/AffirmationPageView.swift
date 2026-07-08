import SwiftUI

/// One full-screen page in the swipe feed (page 0 is today's Home). Transparent — the shell
/// draws the shared background. Streak + swipe hint appear only on page 0.
struct AffirmationPageView: View {
    let affirmation: Affirmation
    let surface: RootedSurface
    let streak: Int?                 // non-nil only on the first (today) page
    let showHint: Bool
    let isSaved: Bool
    let onToggleSave: () -> Void
    let onShare: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            topBar
            Spacer(minLength: 16)
            hero
            Spacer(minLength: 16)
            hintArea
        }
        .padding(.horizontal, 28)
        .padding(.top, 12)
        .padding(.bottom, 6)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var topBar: some View {
        HStack {
            pill(fill: surface.tagFill, stroke: surface.tagStroke) {
                Text(ThemeCatalog.title(for: affirmation.themeKey))
                    .font(.custom(RootedFont.sans, size: 12).weight(.bold))
                    .tracking(1.56).textCase(.uppercase)
                    .foregroundStyle(surface.tagText)
            }
            Spacer()
            if let streak {
                pill(fill: surface.tagFill, stroke: surface.tagStroke) {
                    HStack(spacing: 6) {
                        Image(systemName: "flame.fill")
                            .font(.system(size: 12)).foregroundStyle(surface.streakFlame)
                        Text("\(streak)")
                            .font(.custom(RootedFont.sans, size: 13).weight(.bold))
                            .foregroundStyle(surface.streakText)
                    }
                }
            }
        }
    }

    private var hero: some View {
        VStack(spacing: 28) {
            RoundedRectangle(cornerRadius: 2, style: .continuous)
                .fill(surface.diamond)
                .frame(width: 9, height: 9)
                .rotationEffect(.degrees(45))
            Text(affirmation.text)
                .font(RootedFont.affirmation(37))
                .tracking(-0.185)
                .lineSpacing(10)
                .multilineTextAlignment(.center)
                .foregroundStyle(surface.heroText)
                .fixedSize(horizontal: false, vertical: true)
            HStack(spacing: 16) {
                circleButton(systemName: isSaved ? "bookmark.fill" : "bookmark",
                             tint: isSaved ? surface.savedFill : surface.iconStroke, action: onToggleSave)
                circleButton(systemName: "square.and.arrow.up", tint: surface.iconStroke, action: onShare)
            }
        }
    }

    @ViewBuilder private var hintArea: some View {
        if showHint {
            VStack(spacing: 5) {
                Image(systemName: "chevron.up")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(surface.hint)
                Text("Swipe up for more")
                    .font(.custom(RootedFont.sans, size: 12))
                    .tracking(1.2).textCase(.uppercase)
                    .foregroundStyle(surface.hint)
            }
            .padding(.bottom, 8)
        } else {
            Color.clear.frame(height: 1)
        }
    }

    private func pill<C: View>(fill: Color, stroke: Color, @ViewBuilder _ content: () -> C) -> some View {
        content()
            .padding(.vertical, 9)
            .padding(.horizontal, 15)
            .background(fill)
            .overlay(Capsule().stroke(stroke, lineWidth: 1))
            .clipShape(Capsule())
    }

    private func circleButton(systemName: String, tint: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 19, weight: .regular))
                .foregroundStyle(tint)
                .frame(width: 52, height: 52)
                .background(surface.iconCircleFill)
                .overlay(Circle().stroke(surface.iconCircleStroke, lineWidth: 1))
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
    }
}
