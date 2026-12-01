import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../../domain/models/tutor_language.dart';

/// Text-to-Speech wrapper around `flutter_tts` supporting Marathi, Hindi, and English.
class SpeechService extends ChangeNotifier {
  SpeechService({FlutterTts? tts}) : _tts = tts ?? FlutterTts() {
    _bindHandlers();
  }

  final FlutterTts _tts;
  bool _isSpeaking = false;
  String? _activeUtteranceId;
  String? _lastError;

  bool get isSpeaking => _isSpeaking;
  String? get activeUtteranceId => _activeUtteranceId;
  String? get lastError => _lastError;

  void _bindHandlers() {
    try {
      _tts.setStartHandler(() {
        _isSpeaking = true;
        _lastError = null;
        notifyListeners();
      });
      _tts.setCompletionHandler(() {
        _isSpeaking = false;
        _activeUtteranceId = null;
        notifyListeners();
      });
      _tts.setCancelHandler(() {
        _isSpeaking = false;
        _activeUtteranceId = null;
        notifyListeners();
      });
      _tts.setErrorHandler((message) {
        _isSpeaking = false;
        _activeUtteranceId = null;
        _lastError = message.toString();
        notifyListeners();
      });
    } catch (_) {
      // Safe no-op in headless widget test environments without platform channels.
    }
  }

  Future<void> speak({
    required String text,
    required TutorLanguage language,
    required String utteranceId,
  }) async {
    final cleaned = text.replaceAll(RegExp(r'[*_`#]'), '').trim();
    if (cleaned.isEmpty) return;

    if (_isSpeaking && _activeUtteranceId == utteranceId) {
      await stop();
      return;
    }

    await stop();
    _activeUtteranceId = utteranceId;
    _isSpeaking = true;
    _lastError = null;
    notifyListeners();

    try {
      await _tts.setLanguage(language.ttsLocale);
      await _tts.setSpeechRate(0.48);
      await _tts.speak(cleaned);
    } catch (error) {
      _isSpeaking = false;
      _activeUtteranceId = null;
      _lastError = 'Browser speech synthesis is unavailable here ($error).';
      notifyListeners();
    }
  }

  Future<void> stop() async {
    _isSpeaking = false;
    _activeUtteranceId = null;
    notifyListeners();
    try {
      await _tts.stop();
    } catch (_) {
      // Safe no-op in headless widget tests.
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}
