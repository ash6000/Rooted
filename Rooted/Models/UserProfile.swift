import Foundation
import SwiftData

/// The single local user profile (v1 is account-free — no sign-in). Drives the content engine.
@Model
final class UserProfile {
    var identitySegmentRaw: String
    var selectedThemeKeys: [String]
    var faithEnabled: Bool
    var dailyHour: Int      // 0–23
    var dailyMinute: Int    // 0–59
    var streak: Int
    var lastOpened: Date?
    var hasOnboarded: Bool
    var backgroundStyleRaw: String

    init(
        identitySegment: IdentitySegment = .all,
        selectedThemeKeys: [String] = [],
        faithEnabled: Bool = false,
        dailyHour: Int = 8,
        dailyMinute: Int = 0,
        streak: Int = 0,
        lastOpened: Date? = nil,
        hasOnboarded: Bool = false,
        backgroundStyleRaw: String = "dusk"
    ) {
        self.identitySegmentRaw = identitySegment.rawValue
        self.selectedThemeKeys = selectedThemeKeys
        self.faithEnabled = faithEnabled
        self.dailyHour = dailyHour
        self.dailyMinute = dailyMinute
        self.streak = streak
        self.lastOpened = lastOpened
        self.hasOnboarded = hasOnboarded
        self.backgroundStyleRaw = backgroundStyleRaw
    }

    var identitySegment: IdentitySegment {
        get { IdentitySegment(rawValue: identitySegmentRaw) ?? .all }
        set { identitySegmentRaw = newValue.rawValue }
    }

    var backgroundStyle: AppBackground {
        get { AppBackground(rawValue: backgroundStyleRaw) ?? .dusk }
        set { backgroundStyleRaw = newValue.rawValue }
    }
}
