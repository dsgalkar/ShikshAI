import 'dart:convert';

import 'package:firebase_ai/firebase_ai.dart';

import '../../domain/models/quiz_models.dart';
import '../../domain/models/textbook_page.dart';
import '../../domain/models/tutor_explanation.dart';
import '../../domain/models/tutor_language.dart';

/// Multimodal Gemini 2.5 Flash service powered by `firebase_ai` (Gemini Developer API).
class FirebaseAiService {
  FirebaseAiService({String modelName = 'gemini-2.5-flash'})
    : this._withModel(modelName);

  FirebaseAiService._withModel(this._modelName);

  final String _modelName;

  GenerativeModel _buildModel({
    String? systemInstruction,
    GenerationConfig? generationConfig,
  }) {
    final googleAi = FirebaseAI.googleAI();
    return googleAi.generativeModel(
      model: _modelName,
      systemInstruction: systemInstruction == null
          ? null
          : Content.system(systemInstruction),
      generationConfig: generationConfig,
    );
  }

  Future<TutorExplanation> explainTextbookPage({
    required TextbookPage page,
    required TutorLanguage language,
  }) async {
    final schema = Schema.object(
      properties: {
        'topicTitle': Schema.string(
          description: 'Short clear STEM topic title in the target language.',
        ),
        'summary': Schema.string(
          description: '2-sentence plain summary of the page concept.',
        ),
        'steps': Schema.array(
          minItems: 3,
          maxItems: 5,
          items: Schema.object(
            properties: {
              'stepNumber': Schema.integer(),
              'title': Schema.string(),
              'explanation': Schema.string(),
            },
          ),
        ),
        'keyFormulaOrRule': Schema.string(
          description:
              'Core formula, equation, or scientific rule to remember.',
        ),
        'realWorldExample': Schema.string(
          description: 'Relatable everyday rural/classroom example from Indian student life.',
        ),
      },
    );

    final model = _buildModel(
      systemInstruction:
          'You are ShikshAI, a patient foundational STEM tutor aligned with India NEP 2020. '
          '${language.promptInstruction} '
          'Break down the attached textbook page into clear, encouraging steps for school students.',
      generationConfig: GenerationConfig(
        responseMimeType: 'application/json',
        responseSchema: schema,
        temperature: 0.35,
      ),
    );

    final response = await model.generateContent([
      Content.multi([
        InlineDataPart(page.mimeType, page.bytes),
        TextPart(
          'Analyze this textbook page (${page.fileName}) and teach the main concept step by step in ${language.englishName} (${language.nativeName}).',
        ),
      ]),
    ]);

    final raw = response.text;
    if (raw == null || raw.trim().isEmpty) {
      throw StateError('Empty structured response from Gemini.');
    }

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final rawSteps = (decoded['steps'] as List<dynamic>? ?? const []);
    final steps = <TutorStep>[];
    for (var i = 0; i < rawSteps.length; i++) {
      final item = rawSteps[i] as Map<String, dynamic>;
      steps.add(
        TutorStep(
          stepNumber: (item['stepNumber'] as num?)?.toInt() ?? (i + 1),
          title: (item['title'] as String?) ?? 'Step ${i + 1}',
          explanation: (item['explanation'] as String?) ?? '',
        ),
      );
    }

    return TutorExplanation(
      topicTitle: (decoded['topicTitle'] as String?) ?? page.subject,
      summary: (decoded['summary'] as String?) ?? '',
      steps: steps,
      keyFormulaOrRule: (decoded['keyFormulaOrRule'] as String?) ?? '',
      realWorldExample: (decoded['realWorldExample'] as String?) ?? '',
      fromLiveModel: true,
    );
  }

  Future<QuizSession> generateAdaptiveQuiz({
    required TextbookPage? page,
    required String topicHint,
    required TutorLanguage language,
    required QuizDifficulty difficulty,
  }) async {
    final schema = Schema.object(
      properties: {
        'topicTitle': Schema.string(),
        'questions': Schema.array(
          minItems: 3,
          maxItems: 3,
          items: Schema.object(
            properties: {
              'prompt': Schema.string(),
              'options': Schema.array(
                minItems: 4,
                maxItems: 4,
                items: Schema.string(),
              ),
              'correctIndex': Schema.integer(minimum: 0, maximum: 3),
              'rationale': Schema.string(),
              'hint': Schema.string(),
            },
          ),
        ),
      },
    );

    final model = _buildModel(
      systemInstruction:
          'You are ShikshAI, an adaptive STEM assessment tutor. '
          '${language.promptInstruction} '
          'Generate 3 multiple-choice questions at "${difficulty.label}" difficulty.',
      generationConfig: GenerationConfig(
        responseMimeType: 'application/json',
        responseSchema: schema,
        temperature: 0.4,
      ),
    );

    final parts = <Part>[
      if (page != null) InlineDataPart(page.mimeType, page.bytes),
      TextPart(
        'Create 3 ${difficulty.label}-level STEM check-for-understanding questions '
        'about "$topicHint" in ${language.englishName} (${language.nativeName}).',
      ),
    ];

    final response = await model.generateContent([Content.multi(parts)]);
    final raw = response.text;
    if (raw == null || raw.trim().isEmpty) {
      throw StateError('Empty quiz JSON from Gemini.');
    }

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final rawQuestions = (decoded['questions'] as List<dynamic>? ?? const []);
    final questions = <QuizQuestion>[];
    for (var i = 0; i < rawQuestions.length; i++) {
      final q = rawQuestions[i] as Map<String, dynamic>;
      final opts = (q['options'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList();
      final correctIdx = ((q['correctIndex'] as num?)?.toInt() ?? 0).clamp(
        0,
        opts.isEmpty ? 0 : opts.length - 1,
      );
      questions.add(
        QuizQuestion(
          id: 'live_q_$i',
          prompt: (q['prompt'] as String?) ?? '',
          options: opts,
          correctIndex: correctIdx,
          rationale: (q['rationale'] as String?) ?? '',
          hint: (q['hint'] as String?) ?? '',
        ),
      );
    }

    return QuizSession(
      topicTitle: (decoded['topicTitle'] as String?) ?? topicHint,
      difficulty: difficulty,
      questions: questions,
      fromLiveModel: true,
    );
  }

  Stream<String> streamDoubtReply({
    required String prompt,
    required TextbookPage? activePage,
    required TutorLanguage language,
    required List<({bool isUser, String text})> history,
  }) async* {
    final model = _buildModel(
      systemInstruction:
          'You are ShikshAI, a warm, concise regional-language STEM tutor for school students. '
          '${language.promptInstruction} '
          'Answer step-by-step using short clear paragraphs and concrete examples.',
    );

    final chatHistory = <Content>[
      for (final msg in history)
        msg.isUser
            ? Content.text(msg.text)
            : Content.model([TextPart(msg.text)]),
    ];

    final chat = model.startChat(history: chatHistory);
    final content = Content.multi([
      if (activePage != null)
        InlineDataPart(activePage.mimeType, activePage.bytes),
      TextPart(prompt),
    ]);

    await for (final chunk in chat.sendMessageStream(content)) {
      final text = chunk.text;
      if (text != null && text.isNotEmpty) {
        yield text;
      }
    }
  }
}
