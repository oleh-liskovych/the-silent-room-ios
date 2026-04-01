# The Silent Room - iOS

Native iOS app for The Silent Room messaging application, built with Swift and SwiftUI.

## Tech Stack

- **Language**: Swift 5.9+
- **UI**: SwiftUI
- **Architecture**: MVVM with ObservableObject ViewModels
- **Networking**: URLSession (async/await)
- **Authentication**: Biometric (Face ID / Touch ID)

## Project Structure

```
TheSilentRoom/
├── App/            # App entry point, ContentView, MainTabView
├── Models/         # Data models (User, Contact, Room, Message)
├── Services/       # API service layer
├── ViewModels/     # Auth, Chat, Contacts, Profile view models
├── Views/
│   ├── Auth/       # Sign In / Sign Up
│   ├── Chat/       # Chat list, chat detail, message bubbles
│   ├── Contacts/   # Contacts list, invite partner
│   └── Profile/    # User profile, settings
└── Utils/          # Utility helpers
```

## Requirements

- iOS 16.0+
- Xcode 15.0+

## Dependencies

This app will integrate with the [KMP SDK](https://github.com/oleh-liskovych/the-silent-room-sdk) for shared business logic (via Swift Package Manager framework).
