import SwiftUI
import Combine

@MainActor
class ChatViewModel: ObservableObject {
    @Published var messages: [ChatMessage] = []
    @Published var inputText = ""
    @Published var isGenerating = false
    @Published var selectedImage: UIImage?
    @Published var showTokenCounter = true
    @Published var tokenCount: Int = 0
    @Published var memoryUsage: String = "0 MB"
    
    weak var modelManager: ModelManager?
    
    var canSend: Bool {
        !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || selectedImage != nil
    }
    
    private let inference = MLXInferenceService.shared
    
    func sendMessage() {
        guard canSend, !isGenerating else { return }
        
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        let image = selectedImage
        
        // Add user message
        var userMessage = ChatMessage(role: .user, content: text)
        userMessage.image = image
        messages.append(userMessage)
        
        // Clear input
        inputText = ""
        selectedImage = nil
        
        // Generate response
        Task {
            isGenerating = true
            do {
                let response = try await inference.generate(
                    messages: messages,
                    image: image
                )
                messages.append(response)
                tokenCount += (text.count + (response.content?.count ?? 0))
            } catch {
                let errorMessage = ChatMessage(
                    role: .assistant,
                    content: "Something went wrong: \(error.localizedDescription)"
                )
                messages.append(errorMessage)
            }
            isGenerating = false
        }
    }
}

# Preview
#Preview {
    ChatView()
        .environmentObject(ModelManager())
}
