# Rooted — setup

Day 1 (Jul 8) scaffold: project skeleton + design system + SwiftData models, matching **screen 1a** of the "Rooted iOS UI" Claude Design project. Dark-mode-hero. v1 is **account-free**.

**Status:** ✅ generated and **compile-verified** — `xcodebuild` reports `BUILD SUCCEEDED` for the iOS Simulator SDK (Xcode 16.3).

## Open & run
The Xcode project is already generated:
```
open /Users/desmond/Desktop/Extras/Rooted/Rooted.xcodeproj
```
Then: pick an iPhone simulator → **⌘R**. The app launches into `DesignSystemPreview` (screen 1a) — every color token, gradient, type style, and component, in dark. Also open `DesignSystemPreview.swift` and use the Xcode Canvas (there are `Dark` and `Light` previews).

To run on a **device** (needed later for push/widgets): open **Signing & Capabilities**, pick your Team. Signing is not required for the simulator.

## If you ever need to regenerate the project
The project is built from `project.yml` with [XcodeGen](https://github.com/yonaskolb/XcodeGen) (installed via Homebrew):
```
cd /Users/desmond/Desktop/Extras/Rooted
xcodegen generate
```
Re-run this any time you add files/folders or change build settings. (Source files live under `Rooted/`; `project.yml` is the source of truth for the target, not the `.xcodeproj`.)

## Fonts
`Rooted/Resources/Fonts/` holds the two bundled variable fonts (OFL-licensed, downloaded from Google Fonts — license files included):
- `PlayfairDisplay-VF.ttf` — family **"Playfair Display"** (affirmations)
- `DMSans-VF.ttf` — family **"DM Sans"** (all UI)

Registered in `Rooted/Info.plist` → `UIAppFonts`. `Typography.swift` addresses them by family name + `.weight()` (variable-font weight axis; works on iOS 17). If a weight ever renders wrong, drop in the matching static instance TTF and reference it by its PostScript name.

## What's in here (Jul 8)
- `Rooted/DesignSystem/Color+Tokens.swift` — named tokens (Umber/Aubergine/Surface/Shea/Golden Hour/…), `Color(hex:)`, `LinearGradient.css(angle:)`, `RootedGradient` (dusk/goldenHour/terracotta/deepEmerald), gold button gradient.
- `Rooted/DesignSystem/Typography.swift` — Playfair/DM Sans type scale + `rootedLabelStyle()`.
- `Rooted/DesignSystem/Components/` — `PrimaryButton`, `SecondaryButton`, `Chip`, `SegmentedToggle`, `AffirmationCard` (exact 1a specs).
- `Rooted/Models/` — `Affirmation`, `Theme` (+ 8-theme `seed`), `UserProfile`, `SavedAffirmation` (@Model) + `IdentitySegment`.
- `Rooted/Preview/DesignSystemPreview.swift` — the living 1a reference screen (temporary app root until Home, Jul 10).

## Placeholders to rename when you're ready
- Bundle id: `com.rooted.ios` — in `project.yml` (`PRODUCT_BUNDLE_IDENTIFIER`).
- App Group: `group.com.rooted.ios` — in `Rooted/Rooted.entitlements` **and** `project.yml`. Keep them in sync; re-run `xcodegen generate` after editing.

## Not in Jul 8 (comes later per the build plan)
Content engine (Jul 9) · Home/feed/onboarding/paywall screens · widget target (Jul 13) · OneSignal / RevenueCat · any sign-in.
