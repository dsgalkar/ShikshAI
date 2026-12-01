import 'package:flutter/material.dart';

import '../../../../domain/models/quiz_models.dart';
import '../../../../domain/models/tutor_language.dart';
import '../../../core/theme/shiksh_tokens.dart';
import '../view_models/tutor_view_model.dart';

/// Adaptive 3-question STEM mastery quiz with instant rationale, hints,
/// read-aloud support, and difficulty progression.
class AdaptiveQuizPane extends StatelessWidget {
  const AdaptiveQuizPane({
    super.key,
    required this.viewModel,
    this.isScrollablePage = false,
  });

  final TutorViewModel viewModel;
  final bool isScrollablePage;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;
    final lang = viewModel.language;
    final session = viewModel.quizSession;

    if (viewModel.isGeneratingQuiz) {
      return Container(
        decoration: BoxDecoration(
          color: t.surfaceElevated,
          borderRadius: BorderRadius.circular(ShikshRadii.lg),
          border: Border.all(color: t.inkHairline),
        ),
        padding: const EdgeInsets.all(ShikshSpace.xl),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: t.tealPrimary),
              const SizedBox(height: ShikshSpace.base),
              Text(
                switch (lang) {
                  TutorLanguage.marathi => 'तुमच्या स्तराप्रमाणे सराव चाचणी तयार होत आहे…',
                  TutorLanguage.hindi => 'आपके स्तर के अनुसार प्रश्नोत्तरी तैयार हो रही है…',
                  TutorLanguage.english => 'Crafting an adaptive STEM quiz…',
                },
                style: textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    if (session == null) {
      return Container(
        decoration: BoxDecoration(
          color: t.surfaceElevated,
          borderRadius: BorderRadius.circular(ShikshRadii.lg),
          border: Border.all(color: t.inkHairline),
        ),
        padding: const EdgeInsets.all(ShikshSpace.xl),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.quiz_outlined, size: 36, color: t.tealPrimary),
              const SizedBox(height: ShikshSpace.md),
              Text(
                lang.quizAction,
                style: textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: ShikshSpace.sm),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Text(
                  switch (lang) {
                    TutorLanguage.marathi =>
                        'सक्रिय पाठ्यपुस्तक पानावर आधारित 3 प्रश्नांची चाचणी सुरू करा.',
                    TutorLanguage.hindi =>
                        'वर्तमान पेज पर आधारित 3 प्रश्नों की अभ्यास परीक्षा शुरू करें।',
                    TutorLanguage.english =>
                        'Launch a 3-question check tailored to your current textbook lesson and language.',
                  },
                  style: textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: ShikshSpace.lg),
              FilledButton.icon(
                onPressed: viewModel.generateQuiz,
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(lang.quizAction),
              ),
            ],
          ),
        ),
      );
    }

    final quizContent = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 680),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: ShikshSpace.sm,
            runSpacing: ShikshSpace.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(session.topicTitle, style: textTheme.headlineMedium),
              _DifficultyPill(difficulty: session.difficulty),
            ],
          ),
          const SizedBox(height: ShikshSpace.base),
          Wrap(
            spacing: ShikshSpace.sm,
            runSpacing: ShikshSpace.sm,
            children: [
              for (final level in QuizDifficulty.values)
                ChoiceChip(
                  label: Text(level.label),
                  selected: viewModel.quizDifficulty == level,
                  onSelected: (_) => viewModel.generateQuiz(
                    overrideDifficulty: level,
                  ),
                ),
            ],
          ),
          const SizedBox(height: ShikshSpace.lg),
          for (var i = 0; i < session.questions.length; i++) ...[
            _QuizQuestionBlock(
              index: i,
              question: session.questions[i],
              selectedIndex: viewModel.selectedAnswers[i],
              showHint: viewModel.revealedHints.contains(i),
              language: lang,
              isSpeaking: viewModel.isSpeaking &&
                  viewModel.activeUtteranceId == 'quiz_q_$i',
              onSelectOption: (optIdx) => viewModel.selectQuizAnswer(i, optIdx),
              onToggleHint: () => viewModel.toggleHint(i),
              onReadAloud: () => viewModel.toggleSpeech(
                text:
                    '${session.questions[i].prompt}. ${session.questions[i].options.join(". ")}',
                utteranceId: 'quiz_q_$i',
              ),
            ),
            const SizedBox(height: ShikshSpace.base),
          ],
          if (viewModel.isQuizCompleted)
            _QuizCompletionPanel(
              score: viewModel.quizCorrectCount,
              total: session.questions.length,
              difficulty: session.difficulty,
              language: lang,
              onNextRound: viewModel.launchNextAdaptiveRound,
            ),
        ],
      ),
    );

    return Container(
      decoration: BoxDecoration(
        color: t.surfaceElevated,
        borderRadius: BorderRadius.circular(ShikshRadii.lg),
        border: Border.all(color: t.inkHairline),
      ),
      padding: isScrollablePage ? const EdgeInsets.all(ShikshSpace.lg) : null,
      child: isScrollablePage
          ? quizContent
          : ListView(
              padding: const EdgeInsets.all(ShikshSpace.lg),
              children: [quizContent],
            ),
    );
  }
}

class _DifficultyPill extends StatelessWidget {
  const _DifficultyPill({required this.difficulty});

  final QuizDifficulty difficulty;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: t.saffronTint,
        borderRadius: BorderRadius.circular(ShikshRadii.pill),
        border: Border.all(color: t.warningBorder),
      ),
      child: Text(
        difficulty.label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: t.saffronInk,
              fontSize: 12.5,
            ),
      ),
    );
  }
}

class _QuizQuestionBlock extends StatelessWidget {
  const _QuizQuestionBlock({
    required this.index,
    required this.question,
    required this.selectedIndex,
    required this.showHint,
    required this.language,
    required this.isSpeaking,
    required this.onSelectOption,
    required this.onToggleHint,
    required this.onReadAloud,
  });

  final int index;
  final QuizQuestion question;
  final int? selectedIndex;
  final bool showHint;
  final TutorLanguage language;
  final bool isSpeaking;
  final ValueChanged<int> onSelectOption;
  final VoidCallback onToggleHint;
  final VoidCallback onReadAloud;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;
    final answered = selectedIndex != null;

    return Container(
      padding: const EdgeInsets.all(ShikshSpace.base),
      decoration: BoxDecoration(
        color: t.paperGround,
        borderRadius: BorderRadius.circular(ShikshRadii.md),
        border: Border.all(color: t.inkHairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '${index + 1}. ${question.prompt}',
                  style: textTheme.titleMedium,
                ),
              ),
              IconButton(
                tooltip: isSpeaking
                    ? language.stopListeningLabel
                    : language.listenLabel,
                onPressed: onReadAloud,
                icon: Icon(
                  isSpeaking
                      ? Icons.stop_circle_outlined
                      : Icons.volume_up_outlined,
                  color: isSpeaking ? t.saffronAccent : t.tealPrimary,
                ),
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
              ),
            ],
          ),
          const SizedBox(height: ShikshSpace.md),
          for (var optIdx = 0; optIdx < question.options.length; optIdx++) ...[
            _OptionTile(
              label: question.options[optIdx],
              optionLetter: String.fromCharCode(65 + optIdx),
              isSelected: selectedIndex == optIdx,
              isCorrect: optIdx == question.correctIndex,
              showOutcome: answered,
              onTap: answered ? null : () => onSelectOption(optIdx),
            ),
            const SizedBox(height: ShikshSpace.sm),
          ],
          if (!answered && question.hint.trim().isNotEmpty)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: onToggleHint,
                icon: const Icon(Icons.tips_and_updates_outlined, size: 16),
                label: Text(
                  showHint
                      ? switch (language) {
                          TutorLanguage.marathi => 'सूचना लपवा',
                          TutorLanguage.hindi => 'संकेत छिपाएं',
                          TutorLanguage.english => 'Hide hint',
                        }
                      : switch (language) {
                          TutorLanguage.marathi => 'सूचना पहा',
                          TutorLanguage.hindi => 'संकेत देखें',
                          TutorLanguage.english => 'Need a hint?',
                        },
                ),
              ),
            ),
          if (showHint && !answered)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: ShikshSpace.xs),
              padding: const EdgeInsets.all(ShikshSpace.md),
              decoration: BoxDecoration(
                color: t.saffronTint,
                borderRadius: BorderRadius.circular(ShikshRadii.sm),
                border: Border.all(color: t.warningBorder),
              ),
              child: Text(
                question.hint,
                style: textTheme.bodyMedium?.copyWith(color: t.saffronInk),
              ),
            ),
          if (answered)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: ShikshSpace.xs),
              padding: const EdgeInsets.all(ShikshSpace.md),
              decoration: BoxDecoration(
                color: selectedIndex == question.correctIndex
                    ? t.successTint
                    : t.errorTint,
                borderRadius: BorderRadius.circular(ShikshRadii.sm),
                border: Border.all(
                  color: selectedIndex == question.correctIndex
                      ? t.successBorder
                      : t.errorBorder,
                ),
              ),
              child: Text(
                question.rationale,
                style: textTheme.bodyMedium?.copyWith(
                  color: selectedIndex == question.correctIndex
                      ? t.successInk
                      : t.errorInk,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.optionLetter,
    required this.isSelected,
    required this.isCorrect,
    required this.showOutcome,
    required this.onTap,
  });

  final String label;
  final String optionLetter;
  final bool isSelected;
  final bool isCorrect;
  final bool showOutcome;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;

    Color bg = t.surfaceElevated;
    Color border = t.inkHairline;
    Color textColor = t.inkPrimary;
    IconData? trailingIcon;

    if (showOutcome) {
      if (isCorrect) {
        bg = t.successTint;
        border = t.successBorder;
        textColor = t.successInk;
        trailingIcon = Icons.check_circle_outline_rounded;
      } else if (isSelected) {
        bg = t.errorTint;
        border = t.errorBorder;
        textColor = t.errorInk;
        trailingIcon = Icons.highlight_off_rounded;
      }
    }

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(ShikshRadii.sm),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(ShikshRadii.sm),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(ShikshRadii.sm),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              Container(
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: t.surfaceRecessed,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: t.inkHairline),
                ),
                child: Text(
                  optionLetter,
                  style: textTheme.labelLarge?.copyWith(fontSize: 12),
                ),
              ),
              const SizedBox(width: ShikshSpace.md),
              Expanded(
                child: Text(
                  label,
                  style: textTheme.bodyLarge?.copyWith(color: textColor),
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: ShikshSpace.sm),
                Icon(trailingIcon, size: 20, color: textColor),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizCompletionPanel extends StatelessWidget {
  const _QuizCompletionPanel({
    required this.score,
    required this.total,
    required this.difficulty,
    required this.language,
    required this.onNextRound,
  });

  final int score;
  final int total;
  final QuizDifficulty difficulty;
  final TutorLanguage language;
  final VoidCallback onNextRound;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;
    final advancing = score >= total - 1;

    final nextLabel = switch (language) {
      TutorLanguage.marathi =>
          advancing ? 'पुढील कठीण स्तर घ्या' : 'पायाभूत सराव पुन्हा करा',
      TutorLanguage.hindi =>
          advancing ? 'अगले कठिन स्तर पर बढ़ें' : 'बुनियादी अभ्यास दोहराएं',
      TutorLanguage.english => advancing
          ? 'Advance to ${difficulty.harder().label} Level'
          : 'Practice ${difficulty.easier().label} Level',
    };

    return Container(
      padding: const EdgeInsets.all(ShikshSpace.base),
      decoration: BoxDecoration(
        color: t.tealTint,
        borderRadius: BorderRadius.circular(ShikshRadii.md),
        border: Border.all(color: t.tealPrimary.withValues(alpha: 0.3)),
      ),
      child: Wrap(
        spacing: ShikshSpace.base,
        runSpacing: ShikshSpace.sm,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            'Score: $score / $total',
            style: textTheme.headlineMedium?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          FilledButton.icon(
            onPressed: onNextRound,
            icon: const Icon(Icons.trending_up_rounded, size: 18),
            label: Text(nextLabel),
          ),
        ],
      ),
    );
  }
}
