import Foundation
import SwiftData

/// Seeds the bundled affirmation library and ensures a default profile exists.
/// Idempotent + version-gated so the library can grow through the launch window: bump `version`
/// whenever `affirmations.json` changes and the store is wiped + reseeded on next launch.
enum ContentSeeder {
    static let version = 1
    private static let versionKey = "rooted.contentSeedVersion"

    private struct SeedAffirmation: Decodable {
        let text: String
        let themeKey: String
        let segment: String
        let isFaith: Bool?
    }

    static func seedIfNeeded(_ context: ModelContext) {
        seedAffirmationsIfNeeded(context)
        ensureDefaultProfile(context)
    }

    private static func seedAffirmationsIfNeeded(_ context: ModelContext) {
        let stored = UserDefaults.standard.integer(forKey: versionKey)
        let existing = (try? context.fetchCount(FetchDescriptor<Affirmation>())) ?? 0
        guard stored != version || existing == 0 else { return }

        // Wipe any prior content first (version bump / partial seed) to avoid duplicates.
        try? context.delete(model: Affirmation.self)

        guard let url = Bundle.main.url(forResource: "affirmations", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            assertionFailure("affirmations.json missing from bundle")
            return
        }
        do {
            let rows = try JSONDecoder().decode([SeedAffirmation].self, from: data)
            for r in rows {
                context.insert(Affirmation(
                    text: r.text,
                    themeKey: r.themeKey,
                    identitySegment: IdentitySegment(rawValue: r.segment) ?? .all,
                    isFaith: r.isFaith ?? false
                ))
            }
            try context.save()
            UserDefaults.standard.set(version, forKey: versionKey)
        } catch {
            assertionFailure("Failed to seed affirmations: \(error)")
        }
    }

    /// Create the single local profile if none exists, so the engine works before onboarding
    /// (Jul 17). Onboarding mutates this same row rather than creating a new one.
    private static func ensureDefaultProfile(_ context: ModelContext) {
        let count = (try? context.fetchCount(FetchDescriptor<UserProfile>())) ?? 0
        guard count == 0 else { return }
        context.insert(UserProfile(
            identitySegment: .all,
            selectedThemeKeys: ThemeCatalog.allKeys,
            faithEnabled: false
        ))
        try? context.save()
    }
}
