import Foundation

/// A content theme (screen 1d). Static, curated reference data — NOT persisted in SwiftData.
/// `gradient` selects one of the four signature backgrounds.
struct Theme: Identifiable, Hashable {
    let key: String
    let title: String
    let iconName: String        // SF Symbol placeholder until custom icons land
    let gradient: RootedGradient

    var id: String { key }
}

/// The eight launch themes with their exact display labels (screen 1d).
enum ThemeCatalog {
    static let all: [Theme] = [
        Theme(key: "joy_rest",   title: "Black Joy & Rest",      iconName: "sun.max",        gradient: .goldenHour),
        Theme(key: "confidence", title: "Confidence",            iconName: "flame",          gradient: .goldenHour),
        Theme(key: "healing",    title: "Healing",               iconName: "heart",          gradient: .dusk),
        Theme(key: "ancestry",   title: "Ancestry & Legacy",     iconName: "leaf",           gradient: .deepEmerald),
        Theme(key: "love",       title: "Black Love",            iconName: "heart.circle",   gradient: .terracotta),
        Theme(key: "only_one",   title: "Career & the Only-One", iconName: "briefcase",      gradient: .dusk),
        Theme(key: "money",      title: "Money & Ambition",      iconName: "sparkles",       gradient: .goldenHour),
        Theme(key: "faith",      title: "Faith",                 iconName: "hands.sparkles", gradient: .deepEmerald),
    ]

    static var allKeys: [String] { all.map(\.key) }
    static func theme(for key: String) -> Theme? { all.first { $0.key == key } }
    static func title(for key: String) -> String { theme(for: key)?.title ?? key }
}
