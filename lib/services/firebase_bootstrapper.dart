import 'package:firebase_core/firebase_core.dart';

class FirebaseInitStatus {
  const FirebaseInitStatus({required this.enabled, this.error});

  final bool enabled;
  final Object? error;
}

class FirebaseBootstrapper {
  /// Initializes Firebase if configuration exists; otherwise continues offline.
  ///
  /// This app is designed to run even before you add `google-services.json`
  /// (Android) / `GoogleService-Info.plist` (iOS). If Firebase init fails,
  /// we return `enabled=false` and the app uses local SQLite-only mode.
  static Future<FirebaseInitStatus> tryInitialize() async {
    try {
      await Firebase.initializeApp();
      return const FirebaseInitStatus(enabled: true);
    } catch (e) {
      return FirebaseInitStatus(enabled: false, error: e);
    }
  }
}

