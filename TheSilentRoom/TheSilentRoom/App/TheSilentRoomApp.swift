import SwiftUI

@main
struct TheSilentRoomApp: App {
    @StateObject private var authViewModel = AuthViewModel()
    @AppStorage("isDarkMode") private var isDarkMode = false

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authViewModel)
                .preferredColorScheme(isDarkMode ? .dark : .light)
        }
    }
}
