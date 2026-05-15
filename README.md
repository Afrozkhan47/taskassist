# TaskAssist 📝

TaskAssist is a simple and clean Flutter application designed for an internship assignment. It helps users manage their daily tasks with ease, featuring Firebase Authentication and Firestore for data persistence.

## ✨ Features

- **Authentication**: Secure Sign Up and Login using Firebase Auth.
- **Task Management**: Create, Read, Update, and Delete (CRUD) tasks.
- **Real-time Sync**: Tasks are synced across devices using Cloud Firestore.
- **Task Status**: Mark tasks as completed or pending.
- **Daily Motivation**: Fetches a random motivational quote on every load using the Quotable API.
- **User Specific**: Each user sees only their own tasks.
- **Modern UI**: Clean, indigo-themed interface built with Material 3.

## 🛠️ Technologies Used

- **Flutter**: Cross-platform UI toolkit.
- **Dart**: Programming language.
- **Firebase Auth**: User authentication.
- **Cloud Firestore**: NoSQL database for task storage.
- **HTTP**: For API integration.

## 🚀 Getting Started

### Prerequisites

- Flutter SDK installed.
- Android Studio or VS Code with Flutter extension.
- A Firebase project setup.

### Firebase Setup

1. Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/).
2. Enable **Email/Password** Authentication.
3. Enable **Cloud Firestore** and create a `tasks` collection (or let the app create it).
4. Run `flutterfire configure` to generate `firebase_options.dart`.
5. Ensure `google-services.json` is placed in `android/app/`.

### Running the Project

```bash
# Install dependencies
flutter pub get

# Run on a device or emulator
flutter run
```

### Building the APK

```bash
# Build a release APK
flutter build apk --release
```
The APK will be located at `build/app/outputs/flutter-apk/app-release.apk`.

## 📸 Screenshots

*(Add your screenshots here after building)*

---

**Developed as an Internship Assignment.**
