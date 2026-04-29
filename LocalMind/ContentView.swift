import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            ChatView()
                .tabItem {
                    Label("Chats", systemImage: "bubble.left.and.text.bubble.right")
                }
                .tag(0)
            
            ModelsView()
                .tabItem {
                    Label("Models", systemImage: "cpu")
                }
                .tag(1)
            
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
                .tag(2)
        }
    }
}
