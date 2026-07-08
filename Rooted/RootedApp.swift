import SwiftUI
import SwiftData

@main
struct RootedApp: App {
    let container: ModelContainer

    init() {
        container = RootedApp.makeContainer()
        // Seed the affirmation library + default profile on first launch (idempotent).
        ContentSeeder.seedIfNeeded(container.mainContext)
    }

    /// Builds the SwiftData container at an explicit store URL we control. Dev-time resilience:
    /// if the on-disk store is incompatible (a schema change during the build), wipe it + recreate;
    /// if even that fails, fall back to an in-memory store so the app still launches rather than
    /// crashing. TODO: replace with a versioned schema + MigrationPlan before shipping.
    private static func makeContainer() -> ModelContainer {
        let schema = Schema([Affirmation.self, UserProfile.self, SavedAffirmation.self])
        let dir = URL.applicationSupportDirectory
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        let storeURL = dir.appending(path: "Rooted.store")
        let config = ModelConfiguration(schema: schema, url: storeURL)

        if let c = try? ModelContainer(for: schema, configurations: config) { return c }
        wipeStore(at: storeURL)
        if let c = try? ModelContainer(for: schema, configurations: config) { return c }

        // Last resort — launch with an in-memory store rather than hard-crash.
        let memory = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        if let c = try? ModelContainer(for: schema, configurations: memory) { return c }
        fatalError("Unable to create any ModelContainer for the Rooted schema.")
    }

    private static func wipeStore(at url: URL) {
        let fm = FileManager.default
        for suffix in ["", "-shm", "-wal", "-journal"] {
            try? fm.removeItem(at: URL(fileURLWithPath: url.path + suffix))
        }
    }

    var body: some Scene {
        WindowGroup {
            // Routes onboarding (first run) → the main tab shell. The main app follows the system
            // light/dark setting; onboarding is dark-fixed.
            RootView()
        }
        .modelContainer(container)
    }
}
