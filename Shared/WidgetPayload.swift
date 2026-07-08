import Foundation

/// One day's affirmation snapshot the app writes for the widgets to render.
struct DayWord: Codable, Hashable {
    let date: Date          // start of that day
    let text: String
    let themeTitle: String
    let themeKey: String
}

/// Everything the widgets need — written by the app to the App Group, read by the extension.
struct WidgetPayload: Codable {
    var entries: [DayWord]  // rolling window, one per day (enables daily rollover with no app run)
    var streakCount: Int
    var updatedAt: Date
}
