import SwiftUI

struct ChatListView: View {
    @StateObject private var viewModel = ChatViewModel()
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.rooms) { room in
                    NavigationLink(value: room.id) {
                        HStack(spacing: 12) {
                            Circle()
                                .fill(Color.indigo.opacity(0.2))
                                .frame(width: 48, height: 48)
                                .overlay(
                                    Text(room.members.first?.displayName.prefix(1).uppercased() ?? "?")
                                        .font(.headline)
                                        .foregroundColor(.indigo)
                                )

                            VStack(alignment: .leading, spacing: 4) {
                                Text(room.members.first?.displayName ?? "Unknown")
                                    .font(.headline)

                                if let lastMessage = room.lastMessage {
                                    Text(lastMessage.content)
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                        .lineLimit(1)
                                }
                            }

                            Spacer()

                            if let lastMessage = room.lastMessage {
                                Text(lastMessage.createdAt)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Chats")
            .searchable(text: $searchText, prompt: "Search chats...")
            .navigationDestination(for: String.self) { roomId in
                ChatDetailView(roomId: roomId)
            }
            .task {
                await viewModel.loadRooms()
            }
        }
    }
}
