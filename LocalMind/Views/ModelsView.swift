import SwiftUI

struct ModelsView: View {
    @EnvironmentObject var modelManager: ModelManager
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(modelManager.models) { model in
                        ModelRow(model: model)
                    }
                } header: {
                    Text("Available Models")
                }
                
                if modelManager.isDownloading {
                    Section {
                        VStack(spacing: 12) {
                            ProgressView(value: modelManager.downloadProgress)
                            Text("Downloading \(modelManager.downloadingModelName ?? "")...")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 8)
                    }
                }
                
                Section {
                    HStack {
                        Image(systemName: "info.circle")
                            .foregroundColor(.secondary)
                        Text("Models run locally on your device. No data is sent to the cloud.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Models")
        }
    }
}

struct ModelRow: View {
    let model: LocalModel
    @EnvironmentObject var modelManager: ModelManager
    
    var body: some View {
        HStack(spacing: 12) {
            // Model icon
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.blue.opacity(0.12))
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: model.isActive ? "checkmark.circle.fill" : "cpu")
                        .foregroundColor(model.isActive ? .green : .blue)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(model.displayName)
                    .font(.body.weight(.medium))
                
                HStack(spacing: 8) {
                    Text(model.parameterCount)
                    Text("•")
                    Text(model.diskSize)
                }
                .font(.caption)
                .foregroundColor(.secondary)
                
                // Capability badges
                HStack(spacing: 6) {
                    if model.capabilities.thinking {
                        CapabilityBadge(label: "Thinking", icon: "brain", color: .orange)
                    }
                    if model.capabilities.toolCalling {
                        CapabilityBadge(label: "Tools", icon: "wrench", color: .green)
                    }
                    if model.capabilities.vision {
                        CapabilityBadge(label: "Vision", icon: "eye", color: .purple)
                    }
                }
                .padding(.top, 2)
            }
            
            Spacer()
            
            if model.isDownloaded && !model.isActive {
                Button("Load") {
                    Task { await modelManager.setActive(model) }
                }
                .buttonStyle(.bordered)
                .tint(.blue)
            } else if model.isActive {
                Text("Active")
                    .font(.caption)
                    .foregroundColor(.green)
            } else {
                Button("Get") {
                    Task { try? await modelManager.download(model: model) }
                }
                .buttonStyle(.bordered)
            }
        }
        .padding(.vertical, 4)
    }
}

struct CapabilityBadge: View {
    let label: String
    let icon: String
    let color: Color
    
    var body: some View {
        Label(label, systemImage: icon)
            .font(.system(size: 10, weight: .medium))
            .foregroundColor(color)
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(
                Capsule().fill(color.opacity(0.12))
            )
    }
}
