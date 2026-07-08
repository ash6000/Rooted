import WidgetKit
import SwiftUI

struct LockEntry: TimelineEntry {
    let date: Date
    let text: String
    let streakCount: Int
}

extension LockEntry {
    static let sample = LockEntry(date: .now, text: "Your joy is an act of resistance. Protect it.", streakCount: 12)
    static let empty  = LockEntry(date: .now, text: "Open Rooted to begin.", streakCount: 0)
}

struct LockProvider: TimelineProvider {
    func placeholder(in context: Context) -> LockEntry { .sample }

    func getSnapshot(in context: Context, completion: @escaping (LockEntry) -> Void) {
        completion(current() ?? .sample)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<LockEntry>) -> Void) {
        guard let payload = SharedStore.read(), !payload.entries.isEmpty else {
            completion(Timeline(entries: [.empty], policy: .after(Date().addingTimeInterval(3600))))
            return
        }
        let cal = Calendar.current
        let entries = payload.entries.map { day in
            LockEntry(date: cal.startOfDay(for: day.date), text: day.text, streakCount: payload.streakCount)
        }
        completion(Timeline(entries: entries, policy: .atEnd))
    }

    private func current() -> LockEntry? {
        guard let payload = SharedStore.read() else { return nil }
        let cal = Calendar.current
        let today = cal.startOfDay(for: .now)
        let match = payload.entries.first { cal.isDate($0.date, inSameDayAs: today) } ?? payload.entries.first
        guard let d = match else { return nil }
        return LockEntry(date: d.date, text: d.text, streakCount: payload.streakCount)
    }
}

/// Lock-screen (accessory) widgets — rendered monochrome/tinted by the system.
struct LockWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "RootedLock", provider: LockProvider()) { entry in
            LockView(entry: entry)
        }
        .configurationDisplayName("Rooted")
        .description("Your daily word + streak on the Lock Screen.")
        .supportedFamilies([.accessoryRectangular, .accessoryInline, .accessoryCircular])
    }
}

private struct LockView: View {
    @Environment(\.widgetFamily) private var family
    let entry: LockEntry

    var body: some View {
        switch family {
        case .accessoryCircular: circular
        case .accessoryInline:   inline
        default:                 rectangular
        }
    }

    /// Filled bars this week (mirrors the home Streak widget).
    private var filled: Int {
        let m = entry.streakCount % 7
        return entry.streakCount > 0 && m == 0 ? 7 : m
    }

    private var circular: some View {
        Gauge(value: Double(filled), in: 0...7) {
            Text("Streak")
        } currentValueLabel: {
            Text("\(entry.streakCount)")
        }
        .gaugeStyle(.accessoryCircularCapacity)
        .containerBackground(for: .widget) { AccessoryWidgetBackground() }
    }

    private var inline: some View {
        Label(entry.text, systemImage: "sparkle")
    }

    private var rectangular: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text("ROOTED · TODAY")
                .font(.system(size: 11, weight: .semibold))
                .tracking(0.8)
                .widgetAccentable()
            Text(entry.text)
                .font(.custom("Playfair Display", size: 14))
                .lineLimit(2)
                .minimumScaleFactor(0.85)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .containerBackground(for: .widget) { AccessoryWidgetBackground() }
    }
}

#Preview("Rectangular", as: .accessoryRectangular) { LockWidget() } timeline: { LockEntry.sample }
#Preview("Inline", as: .accessoryInline) { LockWidget() } timeline: { LockEntry.sample }
#Preview("Circular", as: .accessoryCircular) { LockWidget() } timeline: { LockEntry.sample }
