import Foundation

/// Pure daily-streak logic. Call once per app open and write the result back to the profile.
enum StreakTracker {
    /// Given the current streak + last-opened date, compute the streak after opening on `now`.
    /// - first ever open → 1
    /// - same calendar day as last open → unchanged
    /// - the very next day → +1
    /// - a gap (missed a day) → reset to 1
    static func onOpen(
        streak: Int, lastOpened: Date?, now: Date = .now, _ calendar: Calendar = .current
    ) -> (streak: Int, lastOpened: Date) {
        guard let last = lastOpened else { return (max(streak, 1), now) }
        let lastDay = calendar.startOfDay(for: last)
        let today = calendar.startOfDay(for: now)
        if lastDay == today { return (streak, now) }
        let dayDiff = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0
        return dayDiff == 1 ? (streak + 1, now) : (1, now)
    }
}
