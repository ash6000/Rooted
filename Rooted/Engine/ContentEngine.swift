import Foundation

/// Deterministic, pure content selection. Operates on an in-memory `[Affirmation]` (the View
/// fetches via `@Query` and passes it in) so it stays DB-free and easily testable.
///
/// Guarantee: the same profile on the same **calendar day** gets the same affirmation, across
/// app relaunches (the widget + app must agree later). This relies on a stable hash — see below.
enum ContentEngine {

    // MARK: Deterministic hashing

    /// FNV-1a (64-bit). We do NOT use Swift's `Hasher`/`hashValue`: those are seeded randomly
    /// per process, so they'd hand out a different "daily" affirmation after every relaunch.
    static func fnv1a(_ string: String) -> UInt64 {
        var hash: UInt64 = 0xcbf2_9ce4_8422_2325
        for byte in string.utf8 {
            hash = (hash ^ UInt64(byte)) &* 0x0000_0100_0000_01b3
        }
        return hash
    }

    /// Local calendar day key, e.g. "2026-07-09" (rolls at the user's local midnight).
    static func dayKey(_ date: Date, _ calendar: Calendar = .current) -> String {
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        return String(format: "%04d-%02d-%02d", c.year ?? 0, c.month ?? 0, c.day ?? 0)
    }

    /// A stable index in `0..<count` for the given day.
    static func dailyIndex(count: Int, on date: Date, _ calendar: Calendar = .current) -> Int {
        guard count > 0 else { return 0 }
        return Int(fnv1a(dayKey(date, calendar)) % UInt64(count))
    }

    // MARK: Filtering

    /// Affirmations matching the profile's identity + themes + faith setting, in a STABLE order.
    /// (Sorted by `id` because SwiftData fetch order is not guaranteed — the daily index would
    /// otherwise drift.) A graded fallback guarantees a non-empty result whenever the library
    /// isn't empty: themes → drop themes → faith-only → everything.
    static func filteredPool(_ all: [Affirmation], for profile: UserProfile) -> [Affirmation] {
        let sorted = all.sorted { $0.id.uuidString < $1.id.uuidString }
        let selected = Set(profile.selectedThemeKeys)

        func matchSegment(_ a: Affirmation) -> Bool {
            profile.identitySegment == .all
                || a.identitySegment == .all
                || a.identitySegment == profile.identitySegment
        }
        func matchFaith(_ a: Affirmation) -> Bool { profile.faithEnabled || !a.isFaith }
        func matchTheme(_ a: Affirmation) -> Bool { selected.isEmpty || selected.contains(a.themeKey) }

        let primary = sorted.filter { matchSegment($0) && matchFaith($0) && matchTheme($0) }
        if !primary.isEmpty { return primary }
        let noTheme = sorted.filter { matchSegment($0) && matchFaith($0) }
        if !noTheme.isEmpty { return noTheme }
        let faithOnly = sorted.filter { matchFaith($0) }
        if !faithOnly.isEmpty { return faithOnly }
        return sorted
    }

    // MARK: Selection

    /// The single affirmation for `date` (default: today). `nil` only if the library is empty.
    static func affirmationOfTheDay(
        from all: [Affirmation], for profile: UserProfile,
        on date: Date = .now, _ calendar: Calendar = .current
    ) -> Affirmation? {
        let pool = filteredPool(all, for: profile)
        guard !pool.isEmpty else { return nil }
        return pool[dailyIndex(count: pool.count, on: date, calendar)]
    }

    /// The swipe feed: today's affirmation first, then the rest of the filtered pool in a stable
    /// rotation (every item unique). The View decides how many to show / how to page.
    static func feed(
        from all: [Affirmation], for profile: UserProfile,
        on date: Date = .now, _ calendar: Calendar = .current
    ) -> [Affirmation] {
        let pool = filteredPool(all, for: profile)
        guard !pool.isEmpty else { return [] }
        let start = dailyIndex(count: pool.count, on: date, calendar)
        return (0..<pool.count).map { pool[(start + $0) % pool.count] }
    }
}
