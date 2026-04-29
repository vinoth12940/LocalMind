import SwiftUI

struct ModelPickerSheet: View {
    @EnvironmentObject var modelManager: ModelManager
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(modelManager.models) { model in
                    Button {
                        if model.isDownloaded {
                            Task { await modelManager.setActive(model) }
                        }
                        dismiss()
                    } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(model.displayName)
                                    .font(.body.weight(.medium))
                                Text("\(model.parameterCount) • \(model.diskSize)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            if model.isActive {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            } else if !model.isDownloaded {
                                Text("Not downloaded")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    .disabled(!model.isDownloaded)
                }
            }
            .navigationTitle("Select Model")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium])
    }
}
