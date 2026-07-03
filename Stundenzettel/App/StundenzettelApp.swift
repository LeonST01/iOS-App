import SwiftUI
import SwiftData

@main
struct StundenzettelApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
        }
        .modelContainer(for: [WorkSegment.self, AppSettings.self])
    }
}
