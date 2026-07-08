import SwiftUI

/// Settings editor — change the daily reminder time. Reports (hour, minute) via `onDone`.
/// (Persists the time only; notification scheduling is deferred.)
struct TimePickerSheet: View {
    let hour: Int
    let minute: Int
    var onDone: (Int, Int) -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var scheme
    @State private var time: Date

    init(hour: Int, minute: Int, onDone: @escaping (Int, Int) -> Void) {
        self.hour = hour
        self.minute = minute
        self.onDone = onDone
        _time = State(initialValue: Calendar.current.date(bySettingHour: hour, minute: minute, second: 0, of: Date()) ?? Date())
    }

    var body: some View {
        let s = RootedSurface.forScheme(scheme)
        VStack(alignment: .leading, spacing: 12) {
            Text("Daily reminder")
                .font(RootedFont.title).foregroundStyle(s.heroText)
                .padding(.top, 8)
            Text("When do you want your daily word?")
                .font(.custom(RootedFont.sans, size: 15)).foregroundStyle(s.hint)
            DatePicker("", selection: $time, displayedComponents: .hourAndMinute)
                .datePickerStyle(.wheel).labelsHidden()
                .frame(maxWidth: .infinity)
            PrimaryButton(title: "Set my time") {
                let c = Calendar.current.dateComponents([.hour, .minute], from: time)
                onDone(c.hour ?? 8, c.minute ?? 0)
                dismiss()
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background((scheme == .light ? Color(hex: 0xF7EEE2) : Color(hex: 0x1B120E)).ignoresSafeArea())
    }
}
