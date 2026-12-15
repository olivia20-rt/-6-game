import SwiftUI

@main struct MyApp: App {
    @State private var isShowingLaunchScreen = true

    var body: some Scene {
        WindowGroup {
            ZStack {
                if isShowingLaunchScreen {
                    LaunchLoadingView {
                        withAnimation(.easeInOut(duration: 0.45)) {
                            isShowingLaunchScreen = false
                        }
                    }
                    .transition(.opacity)
                } else {
                    ContentView()
                        .transition(.opacity)
                }
            }
        }
    }
}
