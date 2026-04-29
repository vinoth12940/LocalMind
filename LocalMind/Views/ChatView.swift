import SwiftUI
import PhotosUI

struct ChatView: View {
    @EnvironmentObject var modelManager: ModelManager
    @StateObject private var viewModel = ChatViewModel()
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var showModelPicker = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Messages
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 8) {
                            ForEach(viewModel.messages) { message in
                                MessageRow(message: message)
                                    .id(message.id)
                                    .onAppear {
                                        if message.id == viewModel.messages.last?.id {
                                            withAnimation {
                                                proxy.scrollTo(message.id, anchor: .bottom)
                                            }
                                        }
                                    }
                            }
                            
                            if viewModel.isGenerating {
                                ThinkingIndicator()
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                    }
                }
                
                // Vision preview strip
                if viewModel.selectedImage != nil {
                    HStack {
                        if let image = viewModel.selectedImage {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 80, height: 80)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .overlay(alignment: .topTrailing) {
                                    Button {
                                        viewModel.selectedImage = nil
                                    } label: {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundColor(.white)
                                            .background(Circle().fill(Color.black.opacity(0.6)))
                                    }
                                    .padding(4)
                                }
                        }
                        
                        Spacer()
                        
                        // Vision mode indicator
                        Label("Vision", systemImage: "eye.fill")
                            .font(.caption)
                            .foregroundColor(.purple)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(
                                Capsule().fill(Color.purple.opacity(0.15))
                            )
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 8)
                    .animation(.easeInOut, value: viewModel.selectedImage)
                }
                
                // Input bar
                VStack(spacing: 0) {
                    // Token counter
                    if viewModel.showTokenCounter {
                        HStack {
                            Text("Tokens: \(viewModel.tokenCount)")
                                .font(.system(size: 11, weight: .medium, design: .monospaced))
                                .foregroundColor(.secondary)
                            Spacer()
                            Text("Memory: \(viewModel.memoryUsage)")
                                .font(.system(size: 11, weight: .medium, design: .monospaced))
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 4)
                    }
                    
                    HStack(alignment: .bottom, spacing: 8) {
                        // Camera button
                        PhotosPicker(selection: $selectedPhoto, matching: .images) {
                            Image(systemName: "camera.fill")
                                .font(.title3)
                                .foregroundColor(.secondary)
                                .padding(8)
                        }
                        .onChange(of: selectedPhoto) { _, newItem in
                            Task {
                                if let data = try? await newItem?.loadTransferable(type: Data.self),
                                   let image = UIImage(data: data) {
                                    viewModel.selectedImage = image
                                }
                            }
                        }
                        
                        // Text input
                        TextField("Message LocalMind...", text: $viewModel.inputText, axis: .vertical)
                            .lineLimit(1...4)
                            .textFieldStyle(.plain)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(Color(.systemGray6))
                            )
                        
                        // Send button
                        Button {
                            viewModel.sendMessage()
                        } label: {
                            Image(systemName: "arrow.up")
                                .font(.body.weight(.bold))
                                .foregroundColor(.white)
                                .frame(width: 32, height: 32)
                                .background(
                                    Circle()
                                        .fill(viewModel.canSend ? Color.blue : Color(.systemGray4))
                                )
                        }
                        .disabled(!viewModel.canSend)
                    }
                    .padding(.horizontal, 12)
                    .padding(.bottom, 8)
                }
                .background(.ultraThinMaterial)
            }
            .navigationTitle {
                HStack(spacing: 8) {
                    Text("LocalMind")
                        .font(.headline)
                    
                    // "Local" badge
                    Label("Local", systemImage: "lock.fill")
                        .font(.caption2.weight(.semibold))
                        .foregroundColor(.green)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(
                            Capsule().fill(Color.green.opacity(0.15))
                        )
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showModelPicker = true
                    } label: {
                        HStack(spacing: 4) {
                            Text(modelManager.activeModel?.displayName ?? "No Model")
                                .font(.subheadline)
                            Image(systemName: "chevron.down")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .sheet(isPresented: $showModelPicker) {
                ModelPickerSheet()
            }
            .onAppear {
                viewModel.modelManager = modelManager
            }
        }
    }
}

// MARK: - Message Row

struct MessageRow: View {
    let message: ChatMessage
    
    var body: some View {
        HStack {
            if message.role == .user { Spacer() }
            
            VStack(alignment: message.role == .user ? .trailing : .leading, spacing: 4) {
                // Main message bubble
                if let text = message.content {
                    Text(text)
                        .font(.body)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(bubbleColor)
                        )
                        .foregroundColor(textColor)
                }
                
                // Thinking block
                if let thinking = message.thinking {
                    ThinkingBlock(content: thinking)
                }
                
                // Tool call card
                if let toolCall = message.toolCall {
                    ToolCallCard(toolCall: toolCall)
                }
                
                // Image preview
                if let image = message.image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 260)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            
            if message.role == .assistant { Spacer() }
        }
    }
    
    private var bubbleColor: Color {
        message.role == .user ? .blue : Color(.systemGray6)
    }
    
    private var textColor: Color {
        message.role == .user ? .white : .primary
    }
}

// MARK: - Thinking Block

struct ThinkingBlock: View {
    let content: String
    @State private var isExpanded = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Button {
                withAnimation { isExpanded.toggle() }
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "brain")
                        .font(.caption)
                        .foregroundColor(.orange)
                    Text(isExpanded ? "Hide reasoning" : "Show reasoning")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
            
            if isExpanded {
                Text(content)
                    .font(.system(size: 13, design: .monospaced))
                    .foregroundColor(.secondary)
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray5))
                    )
            }
        }
        .padding(.horizontal, 4)
    }
}

// MARK: - Thinking Indicator

struct ThinkingIndicator: View {
    @State private var dots = 0
    
    var body: some View {
        HStack(spacing: 6) {
            ProgressView()
                .scaleEffect(0.7)
            Text("Thinking" + String(repeating: ".", count: dots + 1))
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(12)
        .onAppear {
            withAnimation(.easeInOut(duration: 1).repeatForever(autoreverses: false)) {
                dots = 2
            }
        }
    }
}

// MARK: - Tool Call Card

struct ToolCallCard: View {
    let toolCall: ToolCall
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: systemIcon)
                    .foregroundColor(toolCall.status == .completed ? .green : .orange)
                
                Text(toolCall.name)
                    .font(.subheadline.weight(.medium))
                
                Spacer()
                
                Text(toolCall.status.displayName)
                    .font(.caption)
                    .foregroundColor(toolCall.status == .completed ? .green : .orange)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(
                        Capsule()
                            .fill(toolCall.status == .completed
                                  ? Color.green.opacity(0.15)
                                  : Color.orange.opacity(0.15))
                    )
            }
            
            if toolCall.status == .completed, let result = toolCall.result {
                Text(result)
                    .font(.system(size: 13, design: .monospaced))
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(8)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color(.systemGray6))
                    )
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.green.opacity(0.3), lineWidth: 1)
        )
    }
    
    private var systemIcon: String {
        switch toolCall.name.lowercased() {
        case let name where name.contains("search"): return "magnifyingglass"
        case let name where name.contains("calc"): return "function"
        case let name where name.contains("weather"): return "cloud.sun"
        default: return "wrench.and.screwdriver"
        }
    }
}
