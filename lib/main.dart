import 'package:flutter/material.dart';

import 'app.dart';
import 'data/repositories/shiksh_tutor_repository.dart';
import 'data/services/firebase_initializer.dart';
import 'data/services/speech_service.dart';
import 'ui/features/tutor/view_models/tutor_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final firebaseStatus = await FirebaseInitializer.initializeSafely();
  final repository = ShikshTutorRepository(
    isFirebaseReady: firebaseStatus.isReady,
    initialStatusNote: firebaseStatus.statusMessage,
  );
  final speechService = SpeechService();
  final viewModel = TutorViewModel(
    repository: repository,
    speechService: speechService,
  );

  // Preload the foundational Photosynthesis sample in Marathi so first-time
  // visitors immediately see a complete textbook page and step-by-step lesson.
  await viewModel.loadSamplePage('photosynthesis');

  runApp(ShikshAiApp(viewModel: viewModel));
}
