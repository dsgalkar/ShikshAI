import '../models/quiz_models.dart';
import '../models/textbook_page.dart';
import '../models/tutor_explanation.dart';
import '../models/tutor_language.dart';

/// Domain contract separating UI state from Gemini / offline fallback services.
abstract class TutorRepository {
  bool get isLiveGeminiAvailable;

  String? get statusNote;

  Future<TutorExplanation> explainPage({
    required TextbookPage page,
    required TutorLanguage language,
  });

  Future<QuizSession> generateAdaptiveQuiz({
    required TextbookPage? page,
    required String topicHint,
    required TutorLanguage language,
    required QuizDifficulty difficulty,
  });

  Stream<String> streamDoubtReply({
    required String prompt,
    required TextbookPage? activePage,
    required TutorLanguage language,
    required List<({bool isUser, String text})> history,
  });
}
