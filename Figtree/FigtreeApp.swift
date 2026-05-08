import SwiftUI

@main
struct FigtreeApp: App {
    @State private var appState = AppState()
    @State private var router = AppRouter()
    private let env = AppEnvironment.mock

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(appState)
                .environment(router)
                .environment(env)
                .environment(\.theme, appState.resolvedTheme)
                .environment(\.layout, appState.resolvedLayout)
        }
    }
}
