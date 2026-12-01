import 'package:flutter/foundation.dart';
import 'package:flutter_ai_toolkit/flutter_ai_toolkit.dart';

import '../../domain/models/textbook_page.dart';
import '../../domain/models/tutor_language.dart';
import '../../domain/repositories/tutor_repository.dart';

/// Bridges `flutter_ai_toolkit` [LlmChatView] with [TutorRepository] so
/// follow-up doubts stay grounded in the student's active textbook page and language.
class ShikshLlmProvider extends LlmProvider with ChangeNotifier {
  ShikshLlmProvider({
    required this._repository,
    required TutorLanguage initialLanguage,
  }) : _language = initialLanguage;

  final TutorRepository _repository;
  final List<ChatMessage> _history = [];

  TutorLanguage _language;
  TextbookPage? _activePage;

  void updateContext({
    required TutorLanguage language,
    required TextbookPage? activePage,
  }) {
    _language = language;
    _activePage = activePage;
  }

  void clearHistory() {
    _history.clear();
    notifyListeners();
  }

  @override
  Iterable<ChatMessage> get history => _history;

  @override
  set history(Iterable<ChatMessage> history) {
    _history
      ..clear()
      ..addAll(history);
    notifyListeners();
  }

  @override
  Stream<String> generateStream(
    String prompt, {
    Iterable<Attachment> attachments = const [],
  }) {
    final effectivePage = _pageFromAttachments(attachments) ?? _activePage;
    return _repository.streamDoubtReply(
      prompt: prompt,
      activePage: effectivePage,
      language: _language,
      history: const [],
    );
  }

  @override
  Stream<String> sendMessageStream(
    String prompt, {
    Iterable<Attachment> attachments = const [],
  }) async* {
    final priorHistory = _history
        .map((m) => (isUser: m.origin.isUser, text: m.text ?? ''))
        .toList();

    final userMessage = ChatMessage.user(prompt, attachments);
    final llmMessage = ChatMessage.llm();
    _history.addAll([userMessage, llmMessage]);

    final effectivePage = _pageFromAttachments(attachments) ?? _activePage;

    final stream = _repository.streamDoubtReply(
      prompt: prompt,
      activePage: effectivePage,
      language: _language,
      history: priorHistory,
    );

    yield* stream.map((chunk) {
      llmMessage.append(chunk);
      return chunk;
    });

    notifyListeners();
  }

  TextbookPage? _pageFromAttachments(Iterable<Attachment> attachments) {
    for (final attachment in attachments) {
      if (attachment is ImageFileAttachment) {
        return TextbookPage(
          id: 'chat_${DateTime.now().millisecondsSinceEpoch}',
          fileName: attachment.name,
          mimeType: attachment.mimeType,
          bytes: attachment.bytes,
          subject: _activePage?.subject ?? 'Uploaded Page',
        );
      }
    }
    return null;
  }
}
