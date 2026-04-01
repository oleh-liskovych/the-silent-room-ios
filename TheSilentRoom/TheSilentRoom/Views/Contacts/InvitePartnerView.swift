import SwiftUI

struct InvitePartnerView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = ContactsViewModel()
    @State private var username = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "person.badge.plus")
                    .font(.system(size: 48))
                    .foregroundColor(.indigo)

                Text("Invite Partner")
                    .font(.title2.bold())

                Text("Enter the exact username of the person you want to connect with. For your privacy, there is no user search or browsing.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                TextField("Username", text: $username)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)
                    .padding(.horizontal)

                Button {
                    Task {
                        await viewModel.sendInvitation(username: username)
                        dismiss()
                    }
                } label: {
                    Text("Send Invitation")
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                }
                .buttonStyle(.borderedProminent)
                .tint(.indigo)
                .cornerRadius(12)
                .padding(.horizontal)
                .disabled(username.isEmpty)

                Spacer()
            }
            .navigationTitle("Invite Partner")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
