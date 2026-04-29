import SwiftUI
import Combine

@MainActor
class ModelManager: ObservableObject {
    @Published var activeModel: LocalModel?
    @Published var models: [LocalModel] = ModelCatalog.availableModels
    @Published var isDownloading = false
    @Published var downloadProgress: Double = 0
    @Published var downloadingModelName: String?
    
    private let modelDirectory: URL = {
        // App documents directory for downloaded models
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Models", isDirectory: true)
    }()
    
    init() {
        // Create model directory if needed
        try? FileManager.default.createDirectory(at: modelDirectory, withIntermediateDirectories: true)
        checkDownloadedModels()
    }
    
    /// Check which models are already downloaded
    func checkDownloadedModels() {
        let downloaded = Set(
            (try? FileManager.default.contentsOfDirectory(at: modelDirectory, includingPropertiesForKeys: nil))
                .map { $0.lastPathComponent } ?? []
        )
        
        for i in models.indices {
            models[i].isDownloaded = downloaded.contains(models[i].name)
            if models[i].isActive {
                activeModel = models[i]
            }
        }
    }
    
    /// Download a model
    func download(model: LocalModel) async throws {
        guard !isDownloading else { return }
        
        isDownloading = true
        downloadingModelName = model.displayName
        downloadProgress = 0
        
        let destination = modelDirectory.appendingPathComponent(model.name, isDirectory: true)
        try? FileManager.default.createDirectory(at: destination, withIntermediateDirectories: true)
        
        // TODO: Implement actual download with progress tracking
        // URLSession shared download task with progress delegate
        
        try await Task.sleep(for: .seconds(2)) // placeholder
        
        for i in models.indices {
            if models[i].id == model.id {
                models[i].isDownloaded = true
            }
        }
        
        isDownloading = false
        downloadingModelName = nil
        downloadProgress = 0
    }
    
    /// Set the active model
    func setActive(_ model: LocalModel) async {
        // Unload previous model
        await MLXInferenceService.shared.unloadModel()
        
        // Load new model
        let modelPath = modelDirectory.appendingPathComponent(model.name)
        do {
            try await MLXInferenceService.shared.loadModel(at: modelPath)
            activeModel = model
            
            // Update active state
            for i in models.indices {
                models[i].isActive = (models[i].id == model.id)
            }
        } catch {
            print("Failed to load model: \(error)")
        }
    }
    
    /// Delete a model
    func delete(model: LocalModel) throws {
        let modelPath = modelDirectory.appendingPathComponent(model.name)
        try FileManager.default.removeItem(at: modelPath)
        
        if activeModel?.id == model.id {
            Task { await MLXInferenceService.shared.unloadModel() }
            activeModel = nil
        }
        
        checkDownloadedModels()
    }
}
