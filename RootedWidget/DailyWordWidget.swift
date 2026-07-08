import WidgetKit
import SwiftUI

/// The "Daily Word" home-screen widget (small + medium) — Dusk / Terracotta / Minimal styles,
/// picked in the widget's Edit configuration.
struct DailyWordWidget: Widget {
    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: "RootedDailyWord", intent: DailyWordConfig.self, provider: DailyWordProvider()) { entry in
            DailyWordView(entry: entry)
        }
        .configurationDisplayName("Daily Word")
        .description("Today's affirmation, your way.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
        .contentMarginsDisabled()
    }
}

private struct DailyWordView: View {
    @Environment(\.widgetFamily) private var family
    let entry: RootedEntry
    private var style: WidgetStyle { entry.style }

    var body: some View {
        Group {
            switch family {
            case .systemLarge:  large
            case .systemMedium: medium
            default:            small
            }
        }
        .padding(padding)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .containerBackground(for: .widget) {
            ZStack {
                style.background
                if style.hasTexture { WidgetTexture(color: style.textureTint) }
            }
        }
    }

    private var padding: EdgeInsets {
        switch family {
        case .systemLarge:  EdgeInsets(top: 26, leading: 24, bottom: 24, trailing: 24)
        case .systemMedium: EdgeInsets(top: 20, leading: 22, bottom: 20, trailing: 22)
        default:            EdgeInsets(top: 18, leading: 16, bottom: 18, trailing: 16)
        }
    }

    private var small: some View {
        VStack(alignment: .leading, spacing: 0) {
            eyebrow
            Spacer(minLength: 8)
            affirmation(14.5, lines: 4)
            Spacer(minLength: 6)
            wordmark
        }
    }

    private var medium: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack { eyebrow; Spacer(); streakBadge }
            Spacer(minLength: 8)
            affirmation(19, lines: 3)
            Spacer(minLength: 6)
            HStack(spacing: 6) { wordmark; diamond(6) }
        }
    }

    private var large: some View {
        VStack(alignment: .center, spacing: 0) {
            HStack { eyebrow; Spacer(); streakBadge }
                .frame(maxWidth: .infinity)
            Spacer(minLength: 14)
            diamond(7).padding(.bottom, 14)
            Text(entry.text)
                .font(.custom("Playfair Display", size: 24).weight(.medium))
                .lineSpacing(24 * 0.34)
                .multilineTextAlignment(.center)
                .foregroundStyle(style.text)
                .minimumScaleFactor(0.6)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 14)
            HStack(spacing: 10) {
                actionPill("Save", systemImage: "bookmark", host: "save", accent: false)
                actionPill("Share", systemImage: "square.and.arrow.up", host: "share", accent: true)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    /// A Save/Share pill. Tapping opens the app via a `rooted://` deep link (Save persists today's
    /// word; Share will open the composer once it exists — Jul 19).
    private func actionPill(_ title: String, systemImage: String, host: String, accent: Bool) -> some View {
        let fill   = accent ? style.eyebrow.opacity(0.18) : style.text.opacity(0.10)
        let stroke = accent ? style.eyebrow.opacity(0.55) : style.text.opacity(0.16)
        let fg     = accent ? style.eyebrow : style.text
        return Link(destination: URL(string: "rooted://\(host)")!) {
            HStack(spacing: 5) {
                Image(systemName: systemImage).font(.system(size: 11))
                Text(title).font(.custom("DM Sans", size: 11).weight(.semibold))
            }
            .foregroundStyle(fg)
            .padding(.vertical, 9)
            .padding(.horizontal, 18)
            .background(fill)
            .overlay(Capsule().stroke(stroke, lineWidth: 1))
            .clipShape(Capsule())
        }
    }

    private func affirmation(_ size: CGFloat, lines: Int) -> some View {
        Text(entry.text)
            .font(.custom("Playfair Display", size: size).weight(.medium))
            .lineSpacing(size * 0.30)
            .foregroundStyle(style.text)
            .lineLimit(lines)
            .minimumScaleFactor(0.7)
            .fixedSize(horizontal: false, vertical: true)
    }

    private var eyebrow: some View {
        HStack(spacing: 6) {
            diamond(6)
            Text(entry.themeTitle)
                .font(.custom("DM Sans", size: family == .systemMedium ? 9 : 8.5).weight(.bold))
                .tracking(1.2).textCase(.uppercase)
                .foregroundStyle(style.eyebrow)
                .lineLimit(1)
        }
    }

    private func diamond(_ s: CGFloat) -> some View {
        RoundedRectangle(cornerRadius: 1.5, style: .continuous)
            .fill(style.diamond)
            .frame(width: s, height: s)
            .rotationEffect(.degrees(45))
    }

    private var streakBadge: some View {
        HStack(spacing: 4) {
            Image(systemName: "flame.fill").font(.system(size: 10)).foregroundStyle(style.flameTint)
            Text("\(entry.streakCount)")
                .font(.custom("DM Sans", size: 11).weight(.bold))
                .foregroundStyle(style.streakTint)
        }
    }

    private var wordmark: some View {
        Text("rooted")
            .font(.custom("Playfair Display", size: 10))
            .italic()
            .foregroundStyle(style.wordmark)
    }
}

#Preview("Small · Dusk", as: .systemSmall) { DailyWordWidget() } timeline: { RootedEntry.sample(.dusk) }
#Preview("Small · Terracotta", as: .systemSmall) { DailyWordWidget() } timeline: { RootedEntry.sample(.terracotta) }
#Preview("Small · Minimal", as: .systemSmall) { DailyWordWidget() } timeline: { RootedEntry.sample(.minimal) }
#Preview("Medium · Dusk", as: .systemMedium) { DailyWordWidget() } timeline: { RootedEntry.sample(.dusk) }
#Preview("Large · Dusk", as: .systemLarge) { DailyWordWidget() } timeline: { RootedEntry.sample(.dusk) }
#Preview("Large · Minimal", as: .systemLarge) { DailyWordWidget() } timeline: { RootedEntry.sample(.minimal) }
