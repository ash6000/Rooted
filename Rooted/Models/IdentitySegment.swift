import Foundation

/// Who the app shapes daily words around. "All of us" = the unfiltered pool (default, first-class).
enum IdentitySegment: String, CaseIterable, Codable {
    case blackWomen = "black_women"
    case blackMen   = "black_men"
    case all        = "all"

    var displayName: String {
        switch self {
        case .blackWomen: "Black Women"
        case .blackMen:   "Black Men"
        case .all:        "All of us"
        }
    }

    /// The onboarding microcopy under each option (screen 1c).
    var tagline: String {
        switch self {
        case .blackWomen: "Sis, we got you."
        case .blackMen:   "King, this space is yours too."
        case .all:        "Prefer not to say — words for everybody."
        }
    }
}
