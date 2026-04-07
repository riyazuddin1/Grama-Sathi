# grama_sathi

GramaSathi - digital awareness and public service access for rural users

## Getting Started

This is a production-style Flutter app using:

- Material 3 + modern gradient UI
- Clean folder separation (`screens/`, `widgets/`, `models/`, `services/`, `database/`, `utils/`)
- GoRouter navigation
- Provider state management
- SQLite offline storage (`sqflite`)
- Firebase Authentication + Firestore sync (with safe offline fallback when Firebase isn’t configured)
- Multi-language: English, Telugu, Hindi
- Text-to-Speech audio guidance (`flutter_tts`)

## Run

```bash
cd grama_sathi
flutter pub get
flutter run
```

## Firebase setup (optional but recommended)

The app runs in **offline mode** if Firebase is not configured. To enable Firebase:

- Create a Firebase project
- Add Android/iOS apps
- Download and place:
  - `android/app/google-services.json`
  - `ios/Runner/GoogleService-Info.plist`
- Enable **Email/Password** and **Google** sign-in in Firebase Authentication (Google sign-in also needs platform setup)
- Create Firestore database

Survey responses saved offline will sync to Firestore collection `survey_responses` when online.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
