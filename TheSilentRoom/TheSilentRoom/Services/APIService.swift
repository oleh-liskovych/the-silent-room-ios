import Foundation

class APIService {
    static let shared = APIService()

    private let baseURL: String
    private var token: String?

    private init() {
        self.baseURL = ProcessInfo.processInfo.environment["API_BASE_URL"] ?? "http://localhost:8080"
    }

    func setToken(_ token: String?) {
        self.token = token
    }

    private func makeRequest<T: Decodable>(
        endpoint: String,
        method: String = "GET",
        body: (any Encodable)? = nil
    ) async throws -> T {
        guard let url = URL(string: "\(baseURL)\(endpoint)") else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        if let token = token {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        if let body = body {
            request.httpBody = try JSONEncoder().encode(body)
        }

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw APIError.httpError(statusCode: httpResponse.statusCode)
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(T.self, from: data)
    }

    // MARK: - Auth
    func signUp(request: CreateUserRequest) async throws -> User {
        try await makeRequest(endpoint: "/api/users", method: "POST", body: request)
    }

    func signIn(request: LoginRequest) async throws -> TokenResponse {
        try await makeRequest(endpoint: "/api/token", method: "POST", body: request)
    }

    func getMe() async throws -> User {
        try await makeRequest(endpoint: "/api/users/me")
    }

    func updateMe(request: UpdateUserRequest) async throws -> User {
        try await makeRequest(endpoint: "/api/users/me", method: "PUT", body: request)
    }

    // MARK: - Contacts
    func getContacts() async throws -> [Contact] {
        try await makeRequest(endpoint: "/api/contacts")
    }

    func getIncomingInvitations() async throws -> [Contact] {
        try await makeRequest(endpoint: "/api/contacts/invitations/incoming")
    }

    func getOutgoingInvitations() async throws -> [Contact] {
        try await makeRequest(endpoint: "/api/contacts/invitations/outgoing")
    }

    func sendInvitation(request: InviteRequest) async throws -> Contact {
        try await makeRequest(endpoint: "/api/contacts/invite", method: "POST", body: request)
    }

    // MARK: - Rooms
    func getRooms() async throws -> [Room] {
        try await makeRequest(endpoint: "/api/rooms")
    }

    func getMessages(roomId: String, page: Int = 1) async throws -> MessagePage {
        try await makeRequest(endpoint: "/api/rooms/\(roomId)/messages?page=\(page)")
    }
}

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
}
