import WidgetKit
import SwiftUI

struct StreakEntry: TimelineEntry {
    let date: Date
    let streakCount: Int
}

struct StreakProvider: TimelineProvider {
    func placeholder(in context: Context) -> StreakEntry { StreakEntry(date: .now, streakCount: 12) }

    func getSnapshot(in context: Context, completion: @escaping (StreakEntry) -> Void) {
        completion(StreakEntry(date: .now, streakCount: SharedStore.read()?.streakCount ?? 12))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<StreakEntry>) -> Void) {
        let streak = SharedStore.read()?.streakCount ?? 0
        let entry = StreakEntry(date: .now, streakCount: streak)
        let nextMidnight = Calendar.current.startOfDay(for: Date().addingTimeInterval(86_400))
        completion(Timeline(entries: [entry], policy: .after(nextMidnight)))
    }
}

/// The "Streak" home-screen widget (small, emerald) — days rooted + a 7-bar week ring.
struct StreakWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "RootedStreak", provider: StreakProvider()) { entry in
            StreakView(entry: entry)
        }
        .configurationDisplayName("Streak")
        .description("Your days rooted, at a glance.")
        .supportedFamilies([.systemSmall])
        .contentMarginsDisabled()
    }
}

private struct StreakView: View {
    let entry: StreakEntry

    /// Filled bars this week: streak mod 7 (a completed week shows all 7).
    private var filled: Int {
        let m = entry.streakCount % 7
        return entry.streakCount > 0 && m == 0 ? 7 : m
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 6) {
                Image(systemName: "flame.fill").font(.system(size: 11)).foregroundStyle(Color(hex: 0xE9A94E))
                Text("Streak")
                    .font(.custom("DM Sans", size: 8.5).weight(.bold)).tracking(1.2).textCase(.uppercase)
                    .foregroundStyle(Color(hex: 0x8FD4B4))
            }
            Spacer(minLength: 4)
            Text("\(entry.streakCount)")
                .font(.custom("Playfair Display", size: 44).weight(.semibold))
                .foregroundStyle(Color(hex: 0xF1F7EF))
            Text("days rooted")
                .font(.custom("DM Sans", size: 11))
                .foregroundStyle(Color(hex: 0xF1F7EF, alpha: 0.6))
            Spacer(minLength: 8)
            HStack(spacing: 4) {
                ForEach(0..<7, id: \.self) { i in
                    RoundedRectangle(cornerRadius: 3, style: .continuous)
                        .fill(i < filled ? Color(hex: 0x3E8E6E) : Color(hex: 0xF5EADB, alpha: 0.15))
                        .frame(height: 5)
                }
            }
        }
        .padding(EdgeInsets(top: 18, leading: 16, bottom: 18, trailing: 16))
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .containerBackground(for: .widget) {
            ZStack {
                LinearGradient.css(170, [
                    .init(color: Color(hex: 0x1F3A2E), location: 0),
                    .init(color: Color(hex: 0x101B15), location: 1),
                ])
                RadialGradient(colors: [Color(hex: 0x3E8E6E, alpha: 0.5), .clear],
                               center: UnitPoint(x: 0.5, y: 1.1), startRadius: 0, endRadius: 160)
            }
        }
    }
}

#Preview("Streak", as: .systemSmall) { StreakWidget() } timeline: { StreakEntry(date: .now, streakCount: 12) }
