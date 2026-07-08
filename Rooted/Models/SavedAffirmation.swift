import Foundation
import SwiftData

/// A favorited affirmation (screen 1m "Saved"). Denormalized — it snapshots the affirmation's
/// text + theme so saved items are self-contained and survive a library reseed (which wipes
/// `Affirmation` rows). `affirmationID` links back to the source + de-dupes saves.
@Model
final class SavedAffirmation {
    @Attribute(.unique) var affirmationID: UUID
    var text: String
    var themeKey: String
    var dateSaved: Date

    init(affirmationID: UUID, text: String, themeKey: String, dateSaved: Date = .now) {
        self.affirmationID = affirmationID
        self.text = text
        self.themeKey = themeKey
        self.dateSaved = dateSaved
    }

    convenience init(_ a: Affirmation) {
        self.init(affirmationID: a.id, text: a.text, themeKey: a.themeKey)
    }
}
