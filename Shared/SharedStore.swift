import Foundation

/// Reads/writes the widget payload in the App Group so the app (writer) and the widget extension
/// (reader) share the same data.
enum SharedStore {
    private static let key = "rooted.widgetPayload"
    private static var defaults: UserDefaults? { UserDefaults(suiteName: AppGroup.id) }

    static func write(_ payload: WidgetPayload) {
        guard let data = try? JSONEncoder().encode(payload) else { return }
        defaults?.set(data, forKey: key)
    }

    static func read() -> WidgetPayload? {
        guard let data = defaults?.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(WidgetPayload.self, from: data)
    }
}
