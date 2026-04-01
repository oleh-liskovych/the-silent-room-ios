import Foundation
import SwiftUI

@MainActor
class AuthViewModel: ObservableObject {
    @Published var isAuthenticated = false
    @Published var isLoading = false
    @Published var error: String?
    @Published var currentUser: User?

    private let api = APIService.shared

    func signIn(email: String, password: String) async {
        isLoading = true
        error = nil
        do {
            let response = try await api.signIn(request: LoginRequest(email: email, password: password))
            api.setToken(response.accessToken)
            currentUser = try await api.getMe()
            isAuthenticated = true
        } catch {
            self.error = "Sign in failed. Please check your credentials."
        }
        isLoading = false
    }

    func signUp(username: String, displayName: String, email: String, password: String) async {
        isLoading = true
        error = nil
        do {
            _ = try await api.signUp(request: CreateUserRequest(
                username: username,
                displayName: displayName,
                email: email,
                password: password
            ))
            await signIn(email: email, password: password)
        } catch {
            self.error = "Sign up failed. Please try again."
        }
        isLoading = false
    }

    func signOut() {
        api.setToken(nil)
        currentUser = nil
        isAuthenticated = false
    }
}
