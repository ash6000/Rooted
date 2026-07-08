import SwiftUI
import SwiftData

/// Routes between onboarding (first run) and the main tab shell, based on the profile flag.
struct RootView: View {
    @Query private var profiles: [UserProfile]

    var body: some View {
        if profiles.first?.hasOnboarded == true {
            RootTabView()
        } else {
            OnboardingFlow()
        }
    }
}

#Preview {
    RootView().modelContainer(PreviewData.container)
}
