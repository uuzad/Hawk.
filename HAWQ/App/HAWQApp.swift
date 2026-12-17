import SwiftUI

@main
struct HAWQApp: App {
    @StateObject private var identityStore = IdentityStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(identityStore)
                .preferredColorScheme(.none)
        }
    }
}
