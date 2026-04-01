import Foundation

@MainActor
class ChatViewModel: ObservableObject {
    @Published var rooms: [Room] = []
    @Published var messages: [Message] = []
    @Published var isLoading = false
    @Published var error: String?

    private let api = APIService.shared

    func loadRooms() async {
        isLoading = true
        do {
            rooms = try await api.getRooms()
        } catch {
            self.error = "Failed to load chats."
        }
        isLoading = false
    }

    func loadMessages(roomId: String) async {
        isLoading = true
        do {
            let page = try await api.getMessages(roomId: roomId)
            messages = page.messages.reversed()
        } catch {
            self.error = "Failed to load messages."
        }
        isLoading = false
    }
}
