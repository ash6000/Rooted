import WidgetKit
import Foundation

/// One timeline entry for the Daily Word widget: a day's affirmation + streak + chosen style.
struct RootedEntry: TimelineEntry {
    let date: Date
    let text: String
    let themeTitle: String
    let themeKey: String
    let streakCount: Int
    var style: WidgetStyle = .dusk
}

extension RootedEntry {
    static func sample(_ style: WidgetStyle = .dusk) -> RootedEntry {
        RootedEntry(date: .now, text: "You are allowed to take up space, unapologetically.",
                    themeTitle: "Confidence", themeKey: "confidence", streakCount: 12, style: style)
    }
    static func empty(_ style: WidgetStyle = .dusk) -> RootedEntry {
        RootedEntry(date: .now, text: "Open Rooted to begin.", themeTitle: "Today",
                    themeKey: "dusk", streakCount: 0, style: style)
    }
}

/// Reads the App Group payload the app wrote and builds one entry per day (WidgetKit rolls the
/// word over at midnight with no app run). The chosen `style` comes from the widget configuration.
struct DailyWordProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> RootedEntry { .sample() }

    func snapshot(for configuration: DailyWordConfig, in context: Context) async -> RootedEntry {
        current(style: configuration.style) ?? .sample(configuration.style)
    }

    func timeline(for configuration: DailyWordConfig, in context: Context) async -> Timeline<RootedEntry> {
        guard let payload = SharedStore.read(), !payload.entries.isEmpty else {
            return Timeline(entries: [.empty(configuration.style)],
                            policy: .after(Date().addingTimeInterval(3600)))
        }
        let cal = Calendar.current
        let entries = payload.entries.map { day in
            RootedEntry(date: cal.startOfDay(for: day.date), text: day.text, themeTitle: day.themeTitle,
                        themeKey: day.themeKey, streakCount: payload.streakCount, style: configuration.style)
        }
        return Timeline(entries: entries, policy: .atEnd)
    }

    private func current(style: WidgetStyle) -> RootedEntry? {
        guard let payload = SharedStore.read() else { return nil }
        let cal = Calendar.current
        let today = cal.startOfDay(for: .now)
        let match = payload.entries.first { cal.isDate($0.date, inSameDayAs: today) } ?? payload.entries.first
        guard let d = match else { return nil }
        return RootedEntry(date: d.date, text: d.text, themeTitle: d.themeTitle, themeKey: d.themeKey,
                           streakCount: payload.streakCount, style: style)
    }
}
