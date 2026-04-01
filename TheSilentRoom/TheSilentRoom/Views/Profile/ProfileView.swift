import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = ProfileViewModel()
    @State private var displayName = ""
    @AppStorage("isDarkMode") private var isDarkMode = false

    var body: some View {
        NavigationStack {
            List {
                // Avatar section
                Section {
                    HStack {
                        Spacer()
                        ZStack(alignment: .bottomTrailing) {
                            Circle()
                                .fill(Color.indigo.opacity(0.2))
                                .frame(width: 80, height: 80)
                                .overlay(
                                    Text(viewModel.user?.displayName.prefix(1).uppercased() ?? "?")
                                        .font(.largeTitle)
                                        .foregroundColor(.indigo)
                                )

                            Image(systemName: "camera.fill")
                                .font(.caption)
                                .padding(6)
                                .background(Color.indigo)
                                .foregroundColor(.white)
                                .clipShape(Circle())
                        }
                        Spacer()
                    }
                    .listRowBackground(Color.clear)
                }

                // User info
                Section("Account") {
                    HStack {
                        Text("Username")
                        Spacer()
                        Text("@\(viewModel.user?.username ?? "")")
                            .foregroundColor(.secondary)
                    }

                    HStack {
                        Text("Name")
                        Spacer()
                        TextField("Display Name", text: $displayName)
                            .multilineTextAlignment(.trailing)
                    }
                }

                // Appearance
                Section("Appearance") {
                    Toggle("Dark Mode", isOn: $isDarkMode)
                }

                // Actions
                Section {
                    Button("Log Out", role: .destructive) {
                        authViewModel.signOut()
                    }
                }
            }
            .navigationTitle("Profile")
            .task {
                await viewModel.loadProfile()
                displayName = viewModel.user?.displayName ?? ""
            }
        }
    }
}
