import SwiftUI

struct SettingsView: View {
    @AppStorage("showTokenCounter") private var showTokenCounter = true
    @AppStorage("defaultTemperature") private var temperature = 0.6
    @AppStorage("maxTokens") private var maxTokens = 2048
    @AppStorage("thinkingEnabled") private var thinkingEnabled = true
    @AppStorage("hapticFeedback") private var hapticFeedback = true
    @AppStorage("darkMode") private var darkMode = true
    
    var body: some View {
        NavigationStack {
            List {
                // Model settings
                Section("Model") {
                    HStack {
                        Text("Temperature")
                        Spacer()
                        Text(String(format: "%.1f", temperature))
                            .foregroundColor(.secondary)
                    }
                    
                    Stepper("Temperature", value: $temperature, in: 0...2, step: 0.1)
                    
                    Stepper("Max Tokens", value: $maxTokens, in: 256...8192, step: 256)
                }
                
                // Thinking
                Section("Thinking") {
                    Toggle("Enable Thinking Mode", isOn: $thinkingEnabled)
                    
                    if thinkingEnabled {
                        HStack {
                            Text("Thinking mode shows the model's reasoning process before answering.")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                
                // Display
                Section("Display") {
                    Toggle("Show Token Counter", isOn: $showTokenCounter)
                    Toggle("Dark Mode", isOn: $darkMode)
                }
                
                // About
                Section("About") {
                    HStack {
                        Text("LocalMind")
                        Spacer()
                        Text("v0.1.0")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("Framework")
                        Spacer()
                        Text("MLX (Apple)")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("Privacy")
                        Spacer()
                        Label("All local", systemImage: "checkmark.circle.fill")
                            .foregroundColor(.green)
                    }
                    
                    Link("GitHub", destination: URL(string: "https://github.com/vinoth12940/LocalMind")!)
                }
            }
            .navigationTitle("Settings")
        }
    }
}
