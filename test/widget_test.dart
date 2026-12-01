import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shikshai/app.dart';
import 'package:shikshai/data/repositories/shiksh_tutor_repository.dart';
import 'package:shikshai/data/services/demo_tutor_service.dart';
import 'package:shikshai/data/services/speech_service.dart';
import 'package:shikshai/domain/models/quiz_models.dart';
import 'package:shikshai/domain/models/textbook_page.dart';
import 'package:shikshai/domain/models/tutor_language.dart';
import 'package:shikshai/ui/features/tutor/view_models/tutor_view_model.dart';

Uint8List _tinyPngBytes() => Uint8List.fromList([
      137, 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 1,
      0, 0, 0, 1, 8, 6, 0, 0, 0, 31, 21, 196, 137, 0, 0, 0, 10, 73, 68, 65, 84,
      120, 156, 99, 0, 1, 0, 0, 5, 0, 1, 13, 10, 45, 180, 0, 0, 0, 0, 73, 69,
      78, 68, 174, 66, 96, 130,
    ]);

void main() {
  group('Domain & DemoTutorService', () {
    const demo = DemoTutorService();

    test('explains sample page in Marathi, Hindi, and English', () async {
      final page = TextbookPage(
        id: 'p1',
        fileName: 'photosynthesis.png',
        mimeType: 'image/png',
        bytes: Uint8List.fromList([1, 2, 3]),
        sampleKey: 'photosynthesis',
      );

      for (final lang in TutorLanguage.values) {
        final explanation = await demo.explainTextbookPage(
          page: page,
          language: lang,
        );
        expect(explanation.topicTitle, isNotEmpty);
        expect(explanation.steps.length, 3);
        expect(explanation.keyFormulaOrRule, contains('CO₂'));
      }
    });

    test('adaptive quiz difficulty scales harder and easier cleanly', () {
      expect(QuizDifficulty.foundational.harder(), QuizDifficulty.applied);
      expect(QuizDifficulty.applied.harder(), QuizDifficulty.challenge);
      expect(QuizDifficulty.challenge.harder(), QuizDifficulty.challenge);
      expect(QuizDifficulty.challenge.easier(), QuizDifficulty.applied);
      expect(QuizDifficulty.foundational.easier(), QuizDifficulty.foundational);
    });
  });

  group('ShikshAiApp responsive UI', () {
    TutorViewModel createViewModel() {
      final repo = ShikshTutorRepository(
        isFirebaseReady: false,
        initialStatusNote: 'Demo mode active for test',
        demoTutorService: const DemoTutorService(simulatedDelay: Duration.zero),
      );
      return TutorViewModel(
        repository: repo,
        speechService: SpeechService(),
      );
    }

    testWidgets(
      'renders desktop 1440x900, switches languages, and completes adaptive quiz',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(1440, 900));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        final vm = createViewModel();
        await vm.setCustomPage(
          TextbookPage(
            id: 'test_ohm',
            fileName: 'ohms_law_page.png',
            mimeType: 'image/png',
            bytes: _tinyPngBytes(),
            subject: 'Physics',
            sampleKey: 'ohms_law',
          ),
        );

        await tester.pumpWidget(ShikshAiApp(viewModel: vm, useGoogleFonts: false));
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.text('ShikshAI'), findsOneWidget);
        expect(find.textContaining('ओहमचा नियम'), findsWidgets);

        // Switch to English
        await tester.tap(find.text('English'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.textContaining("Ohm's Law"), findsWidgets);

        // Open Adaptive Quiz tab
        await tester.tap(find.text('Adaptive Quiz'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text("Ohm's Law Mastery Check"), findsOneWidget);
        expect(find.text('V = I × R'), findsOneWidget);

        // Answer all 3 questions and verify Score panel appears
        await tester.ensureVisible(find.text('V = I × R'));
        await tester.tap(find.text('V = I × R'));
        await tester.pump();

        await tester.ensureVisible(find.text('Ohm (Ω)'));
        await tester.tap(find.text('Ohm (Ω)'));
        await tester.pump();

        await tester.ensureVisible(find.text('3 A'));
        await tester.tap(find.text('3 A'));
        await tester.pump(const Duration(milliseconds: 200));

        await tester.ensureVisible(find.text('Score: 3 / 3'));
        expect(find.text('Score: 3 / 3'), findsOneWidget);
        expect(find.text('Advance to Applied Level'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'renders cleanly on mobile 390x844 without overflow',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));

        final vm = createViewModel();
        await vm.setCustomPage(
          TextbookPage(
            id: 'test_py',
            fileName: 'pythagoras_page.png',
            mimeType: 'image/png',
            bytes: _tinyPngBytes(),
            subject: 'Math',
            sampleKey: 'pythagoras',
          ),
        );

        await tester.pumpWidget(ShikshAiApp(viewModel: vm, useGoogleFonts: false));
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.text('ShikshAI'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
