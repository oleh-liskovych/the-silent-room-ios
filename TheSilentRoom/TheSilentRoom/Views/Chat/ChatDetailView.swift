import SwiftUI

struct ChatDetailView: View {
    let roomId: String
    @StateObject private var viewModel = ChatViewModel()
    @State private var messageText = ""

    var body: some View {
        VStack {
            ScrollView {
                LazyVStack(spacing: 8) {
                    ForEach(viewModel.messages) { message in
                        MessageBubbleView(message: message, isOutgoing: false)
                    }
                }
                .padding()
            }

            HStack(spacing: 12) {
                Button(action: {}) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundColor(.indigo)
                }

                TextField("Type a message...", text: $messageText)
                    .textFieldStyle(.roundedBorder)

                Button(action: {
                    // TODO: Send message
                    messageText = ""
                }) {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                        .foregroundColor(.indigo)
                }
                .disabled(messageText.isEmpty)
            }
            .padding()
        }
        .navigationTitle("Chat")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadMessages(roomId: roomId)
        }
    }
}

struct MessageBubbleView: View {
    let message: Message
    let isOutgoing: Bool

    var body: some View {
        HStack {
            if isOutgoing { Spacer() }

            VStack(alignment: isOutgoing ? .trailing : .leading, spacing: 4) {
                Text(message.content)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(isOutgoing ? Color.indigo : Color(.systemGray5))
                    .foregroundColor(isOutgoing ? .white : .primary)
                    .cornerRadius(16)

                Text(message.createdAt)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }

            if !isOutgoing { Spacer() }
        }
    }
}
