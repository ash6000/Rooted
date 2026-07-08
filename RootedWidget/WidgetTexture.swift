import SwiftUI

/// A subtle dot-grain overlay (20px grid) matching the widget mocks. Widgets render once per
/// timeline entry, so this `Canvas` has no ongoing cost.
struct WidgetTexture: View {
    var color: Color

    var body: some View {
        Canvas { context, size in
            let step: CGFloat = 20
            let dot: CGFloat = 2
            var y: CGFloat = 3
            while y < size.height {
                var x: CGFloat = 3
                while x < size.width {
                    context.fill(Path(ellipseIn: CGRect(x: x, y: y, width: dot, height: dot)), with: .color(color))
                    x += step
                }
                y += step
            }
        }
        .allowsHitTesting(false)
    }
}
