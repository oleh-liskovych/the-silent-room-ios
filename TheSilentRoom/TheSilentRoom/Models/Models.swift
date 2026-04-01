import Foundation

struct User: Codable, Identifiable {
    let id: String
    let username: String
    let displayName: String
    let email: String
    let profilePictureUrl: String?
    let createdAt: String
}

struct TokenResponse: Codable {
    let accessToken: String
    let tokenType: String
    let expiresIn: Int
}

struct Contact: Codable, Identifiable {
    let id: String
    let userId: String
    let contactId: String
    let contactUsername: String
    let contactDisplayName: String
    let contactProfilePictureUrl: String?
    let status: String
    let createdAt: String
}

struct Room: Codable, Identifiable {
    let id: String
    let name: String?
    let isGroup: Bool
    let members: [RoomMember]
    let lastMessage: Message?
    let createdAt: String
}

struct RoomMember: Codable {
    let userId: String
    let username: String
    let displayName: String
    let profilePictureUrl: String?
}

struct Message: Codable, Identifiable {
    let id: String
    let roomId: String
    let senderId: String
    let senderUsername: String
    let senderDisplayName: String
    let content: String
    let messageType: String
    let status: String
    let createdAt: String
}

struct MessagePage: Codable {
    let messages: [Message]
    let page: Int
    let pageSize: Int
    let totalPages: Int
    let totalCount: Int
}

// Request models
struct CreateUserRequest: Codable {
    let username: String
    let displayName: String
    let email: String
    let password: String
}

struct LoginRequest: Codable {
    let email: String
    let password: String
}

struct UpdateUserRequest: Codable {
    let displayName: String?
    let email: String?
    let password: String?
}

struct InviteRequest: Codable {
    let username: String
}

struct InvitationResponse: Codable {
    let accept: Bool
}
