# Rooted 🌱

Daily affirmations that actually sound like us — for Black women, Black men, and everyone in between. Built for **RevenueCat Shipaton 2026**.

**Stack:** SwiftUI · SwiftData · WidgetKit · iOS 17+. Account-free (everything local + on-device).

## What's built
- **Content engine** — a deterministic daily "word" (stable per calendar day), filtered by identity, themes, and faith preference.
- **Today** — a vertical, paging affirmation feed with save + share.
- **Saved** — a filterable grid of kept affirmations.
- **Widgets** — home-screen (small/medium/large, multiple styles) + lock-screen (rectangular/inline/circular streak).
- **Onboarding** — Welcome → Identity → Themes → Faith → Time → Notification primer.
- **Share-card composer** — renders any affirmation as a 9:16 image (6 styles) for Stories / Photos.
- **Settings** — edit identity/themes/faith/daily time + an app-wide background theme picker.

## Build
The Xcode project is generated with [XcodeGen](https://github.com/yonaskolb/XcodeGen) from `project.yml`:

```sh
xcodegen generate
open Rooted.xcodeproj
```

See `SETUP.md` for details.
