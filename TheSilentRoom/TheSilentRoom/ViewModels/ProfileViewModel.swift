import Foundation

@MainActor
class ProfileViewModel: ObservableObject {
    @Published var user: User?
    @Published var isLoading = false
    @Published var error: String?

    private let api = APIService.shared

    func loadProfile() async {
        isLoading = true
        do {
            user = try await api.getMe()
        } catch {
            self.error = "Failed to load profile."
        }
        isLoading = false
    }

    func updateDisplayName(_ name: String) async {
        do {
            user = try await api.updateMe(request: UpdateUserRequest(
                displayName: name,
                email: nil,
                password: nil
            ))
        } catch {
            self.error = "Failed to update profile."
        }
    }
}
