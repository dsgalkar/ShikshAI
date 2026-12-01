import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import '../../firebase_options.dart';

/// Result of attempting to bootstrap Firebase Core & anonymous Auth.
class FirebaseInitStatus {
  const FirebaseInitStatus({
    required this.isReady,
    this.statusMessage,
  });

  final bool isReady;
  final String? statusMessage;
}

/// Safely initializes Firebase and anonymous Auth without crashing when keys
/// are absent or connectivity is unavailable.
class FirebaseInitializer {
  const FirebaseInitializer._();

  static Future<FirebaseInitStatus> initializeSafely() async {
    if (!DefaultFirebaseOptions.isConfigured) {
      return const FirebaseInitStatus(
        isReady: false,
        statusMessage:
            'Demo mode active: add Firebase Web options via flutterfire configure or --dart-define to enable live Gemini 2.5 Flash.',
      );
    }

    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      final auth = FirebaseAuth.instance;
      if (auth.currentUser == null) {
        await auth.signInAnonymously();
      }
      return const FirebaseInitStatus(isReady: true);
    } catch (error) {
      return FirebaseInitStatus(
        isReady: false,
        statusMessage:
            'Connectivity or Firebase Auth unavailable ($error). Running offline-resilient Demo mode.',
      );
    }
  }
}
