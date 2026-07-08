import Foundation
import WidgetKit

/// Precomputes the rolling window of daily affirmations + the current streak, writes it to the
/// App Group, and asks WidgetKit to reload. Call on app foreground / profile change.
enum WidgetSync {
    static func refresh(
        for profile: UserProfile,
        affirmations: [Affirmation],
        daysAhead: Int = 14,
        now: Date = .now,
        calendar: Calendar = .current
    ) {
        guard !affirmations.isEmpty else { return }
        let start = calendar.startOfDay(for: now)
        var entries: [DayWord] = []
        for offset in 0..<daysAhead {
            guard let day = calendar.date(byAdding: .day, value: offset, to: start) else { continue }
            guard let aff = ContentEngine.affirmationOfTheDay(from: affirmations, for: profile, on: day, calendar) else { continue }
            entries.append(DayWord(
                date: day,
                text: aff.text,
                themeTitle: ThemeCatalog.title(for: aff.themeKey),
                themeKey: aff.themeKey
            ))
        }
        SharedStore.write(WidgetPayload(entries: entries, streakCount: profile.streak, updatedAt: now))
        WidgetCenter.shared.reloadAllTimelines()
    }
}
