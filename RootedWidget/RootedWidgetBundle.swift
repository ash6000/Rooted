import WidgetKit
import SwiftUI

@main
struct RootedWidgetBundle: WidgetBundle {
    var body: some Widget {
        DailyWordWidget()
        StreakWidget()
        LockWidget()
    }
}
