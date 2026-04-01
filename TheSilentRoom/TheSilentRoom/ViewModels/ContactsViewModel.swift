import Foundation

@MainActor
class ContactsViewModel: ObservableObject {
    @Published var contacts: [Contact] = []
    @Published var incomingInvitations: [Contact] = []
    @Published var outgoingInvitations: [Contact] = []
    @Published var isLoading = false
    @Published var error: String?

    private let api = APIService.shared

    func loadAll() async {
        isLoading = true
        do {
            async let c = api.getContacts()
            async let i = api.getIncomingInvitations()
            async let o = api.getOutgoingInvitations()
            contacts = try await c
            incomingInvitations = try await i
            outgoingInvitations = try await o
        } catch {
            self.error = "Failed to load contacts."
        }
        isLoading = false
    }

    func sendInvitation(username: String) async {
        do {
            _ = try await api.sendInvitation(request: InviteRequest(username: username))
            await loadAll()
        } catch {
            self.error = "Failed to send invitation."
        }
    }
}
