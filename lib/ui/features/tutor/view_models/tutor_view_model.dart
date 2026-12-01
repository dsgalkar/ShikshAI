import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../data/repositories/shiksh_llm_provider.dart';
import '../../../../data/services/sample_pages.dart';
import '../../../../data/services/speech_service.dart';
import '../../../../domain/models/quiz_models.dart';
import '../../../../domain/models/textbook_page.dart';
import '../../../../domain/models/tutor_explanation.dart';
import '../../../../domain/models/tutor_language.dart';
import '../../../../domain/repositories/tutor_repository.dart';

enum WorkspaceMode { tutor, quiz }

/// Presentation ViewModel managing textbook uploads, multimodal explanations,
/// vernacular chat history, TTS playback, and adaptive STEM quizzes.
class TutorViewModel extends ChangeNotifier {
  TutorViewModel({
    required this._repository,
    required this._speechService,
    ImagePicker? imagePicker,
  }) : _imagePicker = imagePicker ?? ImagePicker() {
    _llmProvider = ShikshLlmProvider(
      repository: _repository,
      initialLanguage: _language,
    );
    _speechService.addListener(_onSpeechChanged);
  }

  final TutorRepository _repository;
  final SpeechService _speechService;
  final ImagePicker _imagePicker;
  late final ShikshLlmProvider _llmProvider;

  TutorLanguage _language = TutorLanguage.marathi;
  WorkspaceMode _mode = WorkspaceMode.tutor;
  TextbookPage? _activePage;
  TutorExplanation? _explanation;
  QuizSession? _quizSession;
  QuizDifficulty _quizDifficulty = QuizDifficulty.foundational;

  final Map<int, int> _selectedAnswers = {};
  final Set<int> _revealedHints = {};

  bool _isExplaining = false;
  bool _isGeneratingQuiz = false;
  bool _isPickingImage = false;
  String? _errorMessage;

  TutorLanguage get language => _language;
  WorkspaceMode get mode => _mode;
  TextbookPage? get activePage => _activePage;
  TutorExplanation? get explanation => _explanation;
  QuizSession? get quizSession => _quizSession;
  QuizDifficulty get quizDifficulty => _quizDifficulty;
  Map<int, int> get selectedAnswers => Map.unmodifiable(_selectedAnswers);
  Set<int> get revealedHints => Set.unmodifiable(_revealedHints);

  bool get isExplaining => _isExplaining;
  bool get isGeneratingQuiz => _isGeneratingQuiz;
  bool get isPickingImage => _isPickingImage;
  String? get errorMessage => _errorMessage;

  bool get isLiveGeminiAvailable => _repository.isLiveGeminiAvailable;
  String? get statusNote => _repository.statusNote;
  bool get isSpeaking => _speechService.isSpeaking;
  String? get activeUtteranceId => _speechService.activeUtteranceId;
  String? get speechError => _speechService.lastError;
  ShikshLlmProvider get llmProvider => _llmProvider;

  int get quizCorrectCount {
    final session = _quizSession;
    if (session == null) return 0;
    var count = 0;
    for (var i = 0; i < session.questions.length; i++) {
      if (_selectedAnswers[i] == session.questions[i].correctIndex) {
        count++;
      }
    }
    return count;
  }

  bool get isQuizCompleted {
    final session = _quizSession;
    if (session == null || session.questions.isEmpty) return false;
    return _selectedAnswers.length == session.questions.length;
  }

  void _onSpeechChanged() {
    notifyListeners();
  }

  Future<void> setLanguage(TutorLanguage next) async {
    if (_language == next) return;
    _language = next;
    await _speechService.stop();
    _llmProvider.updateContext(language: _language, activePage: _activePage);
    notifyListeners();

    if (_activePage != null) {
      if (_activePage!.isSample) {
        await loadSamplePage(_activePage!.sampleKey!);
      } else {
        await explainActivePage();
      }
    }
  }

  void setWorkspaceMode(WorkspaceMode nextMode) {
    if (_mode == nextMode) return;
    _mode = nextMode;
    notifyListeners();
    if (nextMode == WorkspaceMode.quiz && _quizSession == null) {
      generateQuiz();
    }
  }

  Future<void> pickTextbookImage(ImageSource source) async {
    _isPickingImage = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final XFile? file = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1600,
        imageQuality: 85,
      );
      if (file == null) {
        _isPickingImage = false;
        notifyListeners();
        return;
      }

      final bytes = await file.readAsBytes();
      final mimeType = _resolveMimeType(file);
      _activePage = TextbookPage(
        id: 'upload_${DateTime.now().millisecondsSinceEpoch}',
        fileName: file.name,
        mimeType: mimeType,
        bytes: bytes,
      );
      _llmProvider.updateContext(language: _language, activePage: _activePage);
      _quizSession = null;
      _selectedAnswers.clear();
      _revealedHints.clear();
      _isPickingImage = false;
      notifyListeners();

      await explainActivePage();
    } catch (error) {
      _isPickingImage = false;
      _errorMessage =
          'Could not read the selected textbook image ($error). Please try another PNG or JPEG photo.';
      notifyListeners();
    }
  }

  Future<void> loadSamplePage(String sampleKey) async {
    _isPickingImage = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final sample = await SampleTextbookPages.buildSample(
        sampleKey: sampleKey,
        language: _language,
      );
      _activePage = sample;
      _llmProvider.updateContext(language: _language, activePage: sample);
      _quizSession = null;
      _selectedAnswers.clear();
      _revealedHints.clear();
      _isPickingImage = false;
      notifyListeners();

      await explainActivePage();
    } catch (error) {
      _isPickingImage = false;
      _errorMessage = 'Could not load sample textbook page ($error).';
      notifyListeners();
    }
  }

  void clearActivePage() {
    _activePage = null;
    _explanation = null;
    _quizSession = null;
    _selectedAnswers.clear();
    _revealedHints.clear();
    _errorMessage = null;
    _speechService.stop();
    _llmProvider.updateContext(language: _language, activePage: null);
    notifyListeners();
  }

  Future<void> explainActivePage() async {
    final page = _activePage;
    if (page == null) return;

    _isExplaining = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository.explainPage(
        page: page,
        language: _language,
      );
      _explanation = result;
    } catch (error) {
      _errorMessage =
          'Unable to analyze the textbook page right now ($error). Retry when ready.';
    } finally {
      _isExplaining = false;
      notifyListeners();
    }
  }

  Future<void> generateQuiz({QuizDifficulty? overrideDifficulty}) async {
    if (overrideDifficulty != null) {
      _quizDifficulty = overrideDifficulty;
    }
    _isGeneratingQuiz = true;
    _errorMessage = null;
    _selectedAnswers.clear();
    _revealedHints.clear();
    notifyListeners();

    try {
      final topicHint =
          _explanation?.topicTitle ?? _activePage?.subject ?? 'Photosynthesis';
      _quizSession = await _repository.generateAdaptiveQuiz(
        page: _activePage,
        topicHint: topicHint,
        language: _language,
        difficulty: _quizDifficulty,
      );
    } catch (error) {
      _errorMessage = 'Could not generate adaptive quiz ($error).';
    } finally {
      _isGeneratingQuiz = false;
      notifyListeners();
    }
  }

  void selectQuizAnswer(int questionIndex, int optionIndex) {
    if (_selectedAnswers.containsKey(questionIndex)) return;
    _selectedAnswers[questionIndex] = optionIndex;
    notifyListeners();
  }

  void toggleHint(int questionIndex) {
    if (_revealedHints.contains(questionIndex)) {
      _revealedHints.remove(questionIndex);
    } else {
      _revealedHints.add(questionIndex);
    }
    notifyListeners();
  }

  Future<void> launchNextAdaptiveRound() async {
    final session = _quizSession;
    if (session == null) return;
    final total = session.questions.length;
    final score = quizCorrectCount;

    final nextDifficulty = score >= total - 1
        ? _quizDifficulty.harder()
        : _quizDifficulty.easier();

    await generateQuiz(overrideDifficulty: nextDifficulty);
  }

  Future<void> toggleSpeech({
    required String text,
    required String utteranceId,
  }) async {
    await _speechService.speak(
      text: text,
      language: _language,
      utteranceId: utteranceId,
    );
  }

  Future<void> stopSpeech() => _speechService.stop();

  Future<void> askQuickDoubt(String prompt) async {
    _mode = WorkspaceMode.tutor;
    notifyListeners();
    await _llmProvider.sendMessageStream(prompt).drain<void>();
    notifyListeners();
  }

  /// Injects a programmatic [TextbookPage] (useful for tests or drag-and-drop).
  Future<void> setCustomPage(TextbookPage page) async {
    _activePage = page;
    _llmProvider.updateContext(language: _language, activePage: page);
    _quizSession = null;
    _selectedAnswers.clear();
    _revealedHints.clear();
    notifyListeners();
    await explainActivePage();
  }

  String _resolveMimeType(XFile file) {
    if (file.mimeType != null && file.mimeType!.startsWith('image/')) {
      return file.mimeType!;
    }
    final lower = file.name.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }

  @override
  void dispose() {
    _speechService.removeListener(_onSpeechChanged);
    _llmProvider.dispose();
    super.dispose();
  }
}
