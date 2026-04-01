import SwiftUI

struct ContactsListView: View {
    @StateObject private var viewModel = ContactsViewModel()
    @State private var showInviteSheet = false

    var body: some View {
        NavigationStack {
            List {
                if !viewModel.incomingInvitations.isEmpty {
                    Section("Incoming Requests") {
                        ForEach(viewModel.incomingInvitations) { invitation in
                            HStack {
                                Circle()
                                    .fill(Color.indigo.opacity(0.2))
                                    .frame(width: 40, height: 40)
                                    .overlay(
                                        Text(invitation.contactDisplayName.prefix(1).uppercased())
                                            .foregroundColor(.indigo)
                                    )

                                VStack(alignment: .leading) {
                                    Text(invitation.contactDisplayName)
                                        .font(.headline)
                                    Text("@\(invitation.contactUsername)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }

                                Spacer()

                                Button("Accept") {}
                                    .buttonStyle(.borderedProminent)
                                    .tint(.green)
                                    .controlSize(.small)

                                Button("Decline") {}
                                    .buttonStyle(.bordered)
                                    .tint(.red)
                                    .controlSize(.small)
                            }
                        }
                    }
                }

                if !viewModel.outgoingInvitations.isEmpty {
                    Section("Outgoing Requests") {
                        ForEach(viewModel.outgoingInvitations) { invitation in
                            HStack {
                                Circle()
                                    .fill(Color.gray.opacity(0.2))
                                    .frame(width: 40, height: 40)
                                    .overlay(
                                        Text(invitation.contactDisplayName.prefix(1).uppercased())
                                            .foregroundColor(.gray)
                                    )

                                VStack(alignment: .leading) {
                                    Text(invitation.contactDisplayName)
                                        .font(.headline)
                                    Text("Pending")
                                        .font(.caption)
                                        .foregroundColor(.orange)
                                }
                            }
                        }
                    }
                }

                Section("Contacts") {
                    ForEach(viewModel.contacts) { contact in
                        HStack(spacing: 12) {
                            Circle()
                                .fill(Color.indigo.opacity(0.2))
                                .frame(width: 48, height: 48)
                                .overlay(
                                    Text(contact.contactDisplayName.prefix(1).uppercased())
                                        .font(.headline)
                                        .foregroundColor(.indigo)
                                )

                            VStack(alignment: .leading) {
                                Text(contact.contactDisplayName)
                                    .font(.headline)
                                Text("@\(contact.contactUsername)")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Contacts")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showInviteSheet = true
                    } label: {
                        Image(systemName: "person.badge.plus")
                    }
                }
            }
            .sheet(isPresented: $showInviteSheet) {
                InvitePartnerView()
            }
            .task {
                await viewModel.loadAll()
            }
        }
    }
}
