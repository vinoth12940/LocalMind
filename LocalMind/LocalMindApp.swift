import SwiftUI

@main
struct LocalMindApp: App {
    @StateObject private var modelManager = ModelManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(modelManager)
                .preferredColorScheme(.dark)
        }
    }
}
