import '../../domain/models/quiz_models.dart';
import '../../domain/models/textbook_page.dart';
import '../../domain/models/tutor_explanation.dart';
import '../../domain/models/tutor_language.dart';
import '../../domain/repositories/tutor_repository.dart';
import '../services/demo_tutor_service.dart';
import '../services/firebase_ai_service.dart';

/// Coordinates Live Firebase AI Logic (`gemini-2.5-flash`) with deterministic
/// offline-resilient fallback so rural/patchy connections never hard-fail.
class ShikshTutorRepository implements TutorRepository {
  ShikshTutorRepository({
    required this._isFirebaseReady,
    String? initialStatusNote,
    FirebaseAiService? firebaseAiService,
    DemoTutorService? demoTutorService,
  })  : _statusNote = initialStatusNote,
        _firebaseAiService = firebaseAiService ?? FirebaseAiService(),
        _demoTutorService = demoTutorService ?? const DemoTutorService();

  bool _isFirebaseReady;
  String? _statusNote;
  final FirebaseAiService _firebaseAiService;
  final DemoTutorService _demoTutorService;

  @override
  bool get isLiveGeminiAvailable => _isFirebaseReady;

  @override
  String? get statusNote => _statusNote;

  @override
  Future<TutorExplanation> explainPage({
    required TextbookPage page,
    required TutorLanguage language,
  }) async {
    if (!_isFirebaseReady) {
      return _demoTutorService.explainTextbookPage(
        page: page,
        language: language,
      );
    }

    try {
      return await _firebaseAiService.explainTextbookPage(
        page: page,
        language: language,
      );
    } catch (error) {
      _statusNote =
          'Live Gemini request fell back to Demo mode ($error).';
      return _demoTutorService.explainTextbookPage(
        page: page,
        language: language,
      );
    }
  }

  @override
  Future<QuizSession> generateAdaptiveQuiz({
    required TextbookPage? page,
    required String topicHint,
    required TutorLanguage language,
    required QuizDifficulty difficulty,
  }) async {
    if (!_isFirebaseReady) {
      return _demoTutorService.generateAdaptiveQuiz(
        page: page,
        topicHint: topicHint,
        language: language,
        difficulty: difficulty,
      );
    }

    try {
      return await _firebaseAiService.generateAdaptiveQuiz(
        page: page,
        topicHint: topicHint,
        language: language,
        difficulty: difficulty,
      );
    } catch (error) {
      _statusNote =
          'Live quiz generation fell back to Demo mode ($error).';
      return _demoTutorService.generateAdaptiveQuiz(
        page: page,
        topicHint: topicHint,
        language: language,
        difficulty: difficulty,
      );
    }
  }

  @override
  Stream<String> streamDoubtReply({
    required String prompt,
    required TextbookPage? activePage,
    required TutorLanguage language,
    required List<({bool isUser, String text})> history,
  }) async* {
    if (!_isFirebaseReady) {
      yield* _demoTutorService.streamDoubtReply(
        prompt: prompt,
        activePage: activePage,
        language: language,
        history: history,
      );
      return;
    }

    try {
      await for (final chunk in _firebaseAiService.streamDoubtReply(
        prompt: prompt,
        activePage: activePage,
        language: language,
        history: history,
      )) {
        yield chunk;
      }
    } catch (error) {
      _isFirebaseReady = false;
      _statusNote =
          'Live Gemini chat interrupted ($error). Switched to Demo mode.';
      yield* _demoTutorService.streamDoubtReply(
        prompt: prompt,
        activePage: activePage,
        language: language,
        history: history,
      );
    }
  }
}
