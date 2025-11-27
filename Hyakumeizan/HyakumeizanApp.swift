import SwiftUI

@main
struct HyakumeizanApp: App {
    @StateObject private var store = MountainStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
