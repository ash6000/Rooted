import Foundation
import SwiftData

/// A single affirmation ("your word"). Tagged by theme + identity segment (+ faith flag).
@Model
final class Affirmation {
    @Attribute(.unique) var id: UUID
    var text: String
    var themeKey: String            // Theme.key
    var identitySegmentRaw: String  // IdentitySegment.rawValue
    var isFaith: Bool

    init(
        id: UUID = UUID(),
        text: String,
        themeKey: String,
        identitySegment: IdentitySegment = .all,
        isFaith: Bool = false
    ) {
        self.id = id
        self.text = text
        self.themeKey = themeKey
        self.identitySegmentRaw = identitySegment.rawValue
        self.isFaith = isFaith
    }

    var identitySegment: IdentitySegment {
        IdentitySegment(rawValue: identitySegmentRaw) ?? .all
    }
}
