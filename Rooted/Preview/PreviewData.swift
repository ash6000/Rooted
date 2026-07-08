import Foundation
import SwiftData

/// In-memory container with a little sample data, for SwiftUI `#Preview`s that use `@Query`.
/// (The real app run uses the on-disk store seeded by `ContentSeeder`.)
@MainActor
enum PreviewData {
    static let container: ModelContainer = {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(
            for: Affirmation.self, UserProfile.self, SavedAffirmation.self,
            configurations: config
        )
        let ctx = container.mainContext
        for row in sample {
            ctx.insert(Affirmation(text: row.0, themeKey: row.1, identitySegment: row.2, isFaith: row.3))
        }
        ctx.insert(UserProfile(identitySegment: .all, selectedThemeKeys: ThemeCatalog.allKeys, hasOnboarded: true))
        for row in savedSample {
            ctx.insert(SavedAffirmation(affirmationID: UUID(), text: row.0, themeKey: row.1))
        }
        return container
    }()

    private static let sample: [(String, String, IdentitySegment, Bool)] = [
        ("You don’t have to earn your rest. You already deserve it.", "joy_rest", .all, false),
        ("You are allowed to take up space, unapologetically.", "confidence", .all, false),
        ("Your softness is not weakness. It’s a kind of courage.", "healing", .all, false),
        ("You come from people who survived far worse than today.", "ancestry", .all, false),
    ]

    private static let savedSample: [(String, String)] = [
        ("You don’t have to earn your rest. You already deserve it.", "joy_rest"),
        ("You come from people who survived far worse than today.", "ancestry"),
        ("Being the only one in the room doesn’t make you less — it makes you the proof.", "only_one"),
        ("Your softness is not weakness. It’s a kind of courage.", "healing"),
    ]
}
