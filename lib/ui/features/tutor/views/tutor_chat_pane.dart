import 'package:flutter/material.dart';
import 'package:flutter_ai_toolkit/flutter_ai_toolkit.dart';
import 'package:material_ui/material_ui.dart' as mui
    show
        DefaultMaterialLocalizations,
        Material,
        MaterialType,
        Theme,
        ThemeData;

import '../../../../domain/models/tutor_explanation.dart';
import '../../../../domain/models/tutor_language.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/shiksh_tokens.dart';
import '../view_models/tutor_view_model.dart';

/// Primary study workspace combining structured step-by-step explanations,
/// TTS read-aloud, and `flutter_ai_toolkit` multimodal chat.
class TutorChatPane extends StatelessWidget {
  const TutorChatPane({
    super.key,
    required this.viewModel,
    this.isScrollablePage = false,
  });

  final TutorViewModel viewModel;
  final bool isScrollablePage;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final lang = viewModel.language;
    final explanation = viewModel.explanation;

    final chatPanel = Container(
      decoration: BoxDecoration(
        color: t.surfaceElevated,
        borderRadius: BorderRadius.circular(ShikshRadii.lg),
        border: Border.all(color: t.inkHairline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ChatPaneHeader(
            language: lang,
            onClear: viewModel.llmProvider.clearHistory,
          ),
          Divider(height: 1, color: t.inkHairline),
          Expanded(
            child: mui.Theme(
              data: mui.ThemeData.light(),
              child: Localizations.override(
                context: context,
                delegates: const [mui.DefaultMaterialLocalizations.delegate],
                child: mui.Material(
                  type: mui.MaterialType.transparency,
                  child: LlmChatView(
                    provider: viewModel.llmProvider,
                    style: AppTheme.chatViewStyle(context),
                    welcomeMessage: _chatWelcome(lang),
                    suggestions: lang.quickPrompts,
                    enableAttachments: true,
                    enableVoiceNotes: false,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    final explanationSection = viewModel.isExplaining
        ? _ExplanationLoadingBanner(language: lang)
        : (explanation != null
            ? _GuidedExplanationSection(
                explanation: explanation,
                language: lang,
                isSpeaking: viewModel.isSpeaking &&
                    viewModel.activeUtteranceId == 'guided_explanation',
                onToggleSpeak: () => viewModel.toggleSpeech(
                  text: explanation.toSpeechScript(),
                  utteranceId: 'guided_explanation',
                ),
                onLaunchQuiz: () {
                  viewModel.setWorkspaceMode(WorkspaceMode.quiz);
                  viewModel.generateQuiz();
                },
              )
            : null);

    if (isScrollablePage) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (explanationSection != null) ...[
            explanationSection,
            const SizedBox(height: ShikshSpace.base),
          ],
          if (viewModel.speechError != null) ...[
            _InlineNotice(message: viewModel.speechError!, isWarning: true),
            const SizedBox(height: ShikshSpace.sm),
          ],
          SizedBox(height: 460, child: chatPanel),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (explanationSection != null) ...[
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 340),
            child: SingleChildScrollView(child: explanationSection),
          ),
          const SizedBox(height: ShikshSpace.base),
        ],
        if (viewModel.speechError != null) ...[
          _InlineNotice(message: viewModel.speechError!, isWarning: true),
          const SizedBox(height: ShikshSpace.sm),
        ],
        Expanded(child: chatPanel),
      ],
    );
  }

  String _chatWelcome(TutorLanguage lang) => switch (lang) {
    TutorLanguage.marathi =>
        'नमस्कार! पानाचा फोटो अपलोड करा किंवा विज्ञान आणि गणिताची कोणतीही शंका मराठीत विचारा.',
    TutorLanguage.hindi =>
        'नमस्ते! किताब के पेज की फ़ोटो जोड़ें या विज्ञान और गणित का कोई भी सवाल हिंदी में पूछें।',
    TutorLanguage.english =>
        'Ask any STEM question below or attach a textbook page photo for a step-by-step explanation.',
  };
}

class _ExplanationLoadingBanner extends StatelessWidget {
  const _ExplanationLoadingBanner({required this.language});

  final TutorLanguage language;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final label = switch (language) {
      TutorLanguage.marathi => 'पाठ्यपुस्तक पानाचे विश्लेषण सुरू आहे…',
      TutorLanguage.hindi => 'पाठ्यपुस्तक पेज का विश्लेषण हो रहा है…',
      TutorLanguage.english => 'Analyzing textbook page step by step…',
    };

    return Semantics(
      liveRegion: true,
      label: label,
      child: Container(
        padding: const EdgeInsets.all(ShikshSpace.base),
        decoration: BoxDecoration(
          color: t.tealTint,
          borderRadius: BorderRadius.circular(ShikshRadii.lg),
          border: Border.all(color: t.tealPrimary.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2.4,
                color: t.tealPrimary,
              ),
            ),
            const SizedBox(width: ShikshSpace.md),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: t.inkPrimary,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GuidedExplanationSection extends StatelessWidget {
  const _GuidedExplanationSection({
    required this.explanation,
    required this.language,
    required this.isSpeaking,
    required this.onToggleSpeak,
    required this.onLaunchQuiz,
  });

  final TutorExplanation explanation;
  final TutorLanguage language;
  final bool isSpeaking;
  final VoidCallback onToggleSpeak;
  final VoidCallback onLaunchQuiz;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: t.surfaceElevated,
        borderRadius: BorderRadius.circular(ShikshRadii.lg),
        border: Border.all(color: t.inkHairline),
      ),
      padding: const EdgeInsets.all(ShikshSpace.lg),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: ShikshSpace.md,
              runSpacing: ShikshSpace.sm,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Text(
                    explanation.topicTitle,
                    style: textTheme.headlineMedium,
                  ),
                ),
                Wrap(
                  spacing: ShikshSpace.sm,
                  runSpacing: ShikshSpace.sm,
                  children: [
                    OutlinedButton.icon(
                      onPressed: onToggleSpeak,
                      icon: Icon(
                        isSpeaking
                            ? Icons.stop_circle_outlined
                            : Icons.volume_up_outlined,
                        size: 18,
                        color: isSpeaking ? t.saffronAccent : t.tealPrimary,
                      ),
                      label: Text(
                        isSpeaking
                            ? language.stopListeningLabel
                            : language.listenLabel,
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: onLaunchQuiz,
                      icon: const Icon(Icons.bolt_rounded, size: 18),
                      label: Text(language.quizAction),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: ShikshSpace.sm),
            SelectableText(explanation.summary, style: textTheme.bodyLarge),
            const SizedBox(height: ShikshSpace.base),
            Divider(height: 1, color: t.inkHairline),
            const SizedBox(height: ShikshSpace.base),
            for (final step in explanation.steps) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: ShikshSpace.md),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: t.tealTint,
                        borderRadius: BorderRadius.circular(ShikshRadii.sm),
                        border: Border.all(
                          color: t.tealPrimary.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Text(
                        '${step.stepNumber}',
                        style: textTheme.labelLarge?.copyWith(
                          color: t.tealPrimary,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                    const SizedBox(width: ShikshSpace.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(step.title, style: textTheme.titleMedium),
                          const SizedBox(height: 2),
                          SelectableText(
                            step.explanation,
                            style: textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (explanation.keyFormulaOrRule.trim().isNotEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(ShikshSpace.md),
                decoration: BoxDecoration(
                  color: t.saffronTint,
                  borderRadius: BorderRadius.circular(ShikshRadii.md),
                  border: Border.all(color: t.warningBorder),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.functions_rounded,
                      size: 20,
                      color: t.saffronInk,
                    ),
                    const SizedBox(width: ShikshSpace.sm),
                    Expanded(
                      child: SelectableText(
                        explanation.keyFormulaOrRule,
                        style: textTheme.titleMedium?.copyWith(
                          color: t.saffronInk,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: ShikshSpace.sm),
            ],
            if (explanation.realWorldExample.trim().isNotEmpty)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    size: 18,
                    color: t.tealPrimary,
                  ),
                  const SizedBox(width: ShikshSpace.sm),
                  Expanded(
                    child: SelectableText(
                      explanation.realWorldExample,
                      style: textTheme.bodyMedium?.copyWith(
                        color: t.inkPrimary,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ChatPaneHeader extends StatelessWidget {
  const _ChatPaneHeader({
    required this.language,
    required this.onClear,
  });

  final TutorLanguage language;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final label = switch (language) {
      TutorLanguage.marathi => 'शंका निरसन संवाद',
      TutorLanguage.hindi => 'संवाद और प्रश्नोत्तर',
      TutorLanguage.english => 'Interactive Doubt Chat',
    };

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: ShikshSpace.base,
        vertical: ShikshSpace.sm,
      ),
      child: Row(
        children: [
          Icon(Icons.forum_outlined, size: 18, color: t.tealPrimary),
          const SizedBox(width: ShikshSpace.sm),
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.titleMedium),
          ),
          TextButton.icon(
            onPressed: onClear,
            icon: const Icon(Icons.refresh_rounded, size: 16),
            label: Text(
              switch (language) {
                TutorLanguage.marathi => 'नवीन संवाद',
                TutorLanguage.hindi => 'नई चैट',
                TutorLanguage.english => 'New chat',
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _InlineNotice extends StatelessWidget {
  const _InlineNotice({required this.message, this.isWarning = false});

  final String message;
  final bool isWarning;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    return Container(
      padding: const EdgeInsets.all(ShikshSpace.md),
      decoration: BoxDecoration(
        color: isWarning ? t.warningTint : t.errorTint,
        borderRadius: BorderRadius.circular(ShikshRadii.sm),
        border: Border.all(
          color: isWarning ? t.warningBorder : t.errorBorder,
        ),
      ),
      child: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isWarning ? t.saffronInk : t.errorInk,
            ),
      ),
    );
  }
}
