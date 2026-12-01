import 'package:flutter/material.dart';

import '../../../../domain/models/tutor_language.dart';
import '../../../core/theme/shiksh_tokens.dart';
import '../../../core/widgets/language_switcher.dart';
import '../../../core/widgets/shiksh_brand_mark.dart';
import '../../../core/widgets/status_badge.dart';
import '../view_models/tutor_view_model.dart';
import 'adaptive_quiz_pane.dart';
import 'textbook_rail.dart';
import 'tutor_chat_pane.dart';

/// Main responsive ShikshAI study workbench.
class TutorWorkspaceScreen extends StatelessWidget {
  const TutorWorkspaceScreen({super.key, required this.viewModel});

  final TutorViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: t.paperGround,
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 960;
                final isCompactHeader = constraints.maxWidth < 720;
                final horizontalPad =
                    isCompactHeader ? ShikshSpace.md : ShikshSpace.lg;

                if (!isWide) {
                  return ListView(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPad,
                      vertical: ShikshSpace.base,
                    ),
                    children: [
                      _TopHeaderBar(
                        viewModel: viewModel,
                        compact: isCompactHeader,
                      ),
                      if (viewModel.errorMessage != null) ...[
                        const SizedBox(height: ShikshSpace.sm),
                        _ErrorBanner(
                          message: viewModel.errorMessage!,
                          onRetry: viewModel.explainActivePage,
                        ),
                      ] else if (viewModel.statusNote != null &&
                          !viewModel.isLiveGeminiAvailable) ...[
                        const SizedBox(height: ShikshSpace.sm),
                        _DemoSetupBanner(note: viewModel.statusNote!),
                      ],
                      const SizedBox(height: ShikshSpace.base),
                      TextbookRail(viewModel: viewModel, compact: true),
                      const SizedBox(height: ShikshSpace.md),
                      _WorkspaceModeBar(viewModel: viewModel),
                      const SizedBox(height: ShikshSpace.md),
                      if (viewModel.mode == WorkspaceMode.tutor)
                        TutorChatPane(
                          viewModel: viewModel,
                          isScrollablePage: true,
                        )
                      else
                        AdaptiveQuizPane(
                          viewModel: viewModel,
                          isScrollablePage: true,
                        ),
                    ],
                  );
                }

                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1320),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPad,
                        vertical: ShikshSpace.base,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _TopHeaderBar(
                            viewModel: viewModel,
                            compact: false,
                          ),
                          if (viewModel.errorMessage != null) ...[
                            const SizedBox(height: ShikshSpace.sm),
                            _ErrorBanner(
                              message: viewModel.errorMessage!,
                              onRetry: viewModel.explainActivePage,
                            ),
                          ] else if (viewModel.statusNote != null &&
                              !viewModel.isLiveGeminiAvailable) ...[
                            const SizedBox(height: ShikshSpace.sm),
                            _DemoSetupBanner(note: viewModel.statusNote!),
                          ],
                          const SizedBox(height: ShikshSpace.base),
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                SizedBox(
                                  width: 400,
                                  child: SingleChildScrollView(
                                    child: TextbookRail(viewModel: viewModel),
                                  ),
                                ),
                                const SizedBox(width: ShikshSpace.lg),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      _WorkspaceModeBar(viewModel: viewModel),
                                      const SizedBox(height: ShikshSpace.md),
                                      Expanded(
                                        child:
                                            viewModel.mode ==
                                                WorkspaceMode.tutor
                                            ? TutorChatPane(
                                                viewModel: viewModel,
                                              )
                                            : AdaptiveQuizPane(
                                                viewModel: viewModel,
                                              ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _TopHeaderBar extends StatelessWidget {
  const _TopHeaderBar({required this.viewModel, required this.compact});

  final TutorViewModel viewModel;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ShikshSpace.base,
        vertical: ShikshSpace.md,
      ),
      decoration: BoxDecoration(
        color: t.surfaceElevated,
        borderRadius: BorderRadius.circular(ShikshRadii.lg),
        border: Border.all(color: t.inkHairline),
      ),
      child: Wrap(
        spacing: ShikshSpace.base,
        runSpacing: ShikshSpace.sm,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Wrap(
            spacing: ShikshSpace.md,
            runSpacing: ShikshSpace.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const ShikshBrandMark(size: 38),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('ShikshAI', style: textTheme.titleLarge),
                  if (!compact)
                    Text(
                      'Regional-Language STEM Tutor',
                      style: textTheme.bodyMedium,
                    ),
                ],
              ),
              StatusBadge(
                isLive: viewModel.isLiveGeminiAvailable,
                compact: compact,
              ),
            ],
          ),
          LanguageSwitcher(
            selected: viewModel.language,
            onChanged: viewModel.setLanguage,
          ),
        ],
      ),
    );
  }
}

class _WorkspaceModeBar extends StatelessWidget {
  const _WorkspaceModeBar({required this.viewModel});

  final TutorViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final lang = viewModel.language;

    return Wrap(
      spacing: ShikshSpace.sm,
      runSpacing: ShikshSpace.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _ModeTabButton(
          label: switch (lang) {
            TutorLanguage.marathi => 'पायरी-पायरीने मार्गदर्शन आणि संवाद',
            TutorLanguage.hindi => 'चरणबद्ध व्याख्या और चैट',
            TutorLanguage.english => 'Tutor & Doubt Chat',
          },
          icon: Icons.auto_stories_outlined,
          selected: viewModel.mode == WorkspaceMode.tutor,
          onTap: () => viewModel.setWorkspaceMode(WorkspaceMode.tutor),
        ),
        _ModeTabButton(
          label: switch (lang) {
            TutorLanguage.marathi => 'सराव चाचणी',
            TutorLanguage.hindi => 'अभ्यास प्रश्नोत्तरी',
            TutorLanguage.english => 'Adaptive Quiz',
          },
          icon: Icons.quiz_outlined,
          selected: viewModel.mode == WorkspaceMode.quiz,
          onTap: () => viewModel.setWorkspaceMode(WorkspaceMode.quiz),
        ),
        if (viewModel.isSpeaking)
          TextButton.icon(
            onPressed: viewModel.stopSpeech,
            icon: Icon(Icons.stop_rounded, color: t.saffronAccent, size: 18),
            label: Text(lang.stopListeningLabel),
          ),
      ],
    );
  }
}

class _ModeTabButton extends StatelessWidget {
  const _ModeTabButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? t.tealPrimary : t.surfaceElevated,
        borderRadius: BorderRadius.circular(ShikshRadii.sm),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(ShikshRadii.sm),
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(ShikshRadii.sm),
              border: Border.all(
                color: selected ? t.tealPrimary : t.inkHairline,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: selected ? Colors.white : t.inkSecondary,
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: textTheme.labelLarge?.copyWith(
                    color: selected ? Colors.white : t.inkPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DemoSetupBanner extends StatelessWidget {
  const _DemoSetupBanner({required this.note});

  final String note;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ShikshSpace.base,
        vertical: ShikshSpace.sm,
      ),
      decoration: BoxDecoration(
        color: t.saffronTint,
        borderRadius: BorderRadius.circular(ShikshRadii.sm),
        border: Border.all(color: t.warningBorder),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline_rounded, size: 18, color: t.saffronInk),
          const SizedBox(width: ShikshSpace.sm),
          Expanded(
            child: Text(
              note,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: t.saffronInk,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ShikshSpace.base,
        vertical: ShikshSpace.sm,
      ),
      decoration: BoxDecoration(
        color: t.errorTint,
        borderRadius: BorderRadius.circular(ShikshRadii.sm),
        border: Border.all(color: t.errorBorder),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, size: 18, color: t.errorInk),
          const SizedBox(width: ShikshSpace.sm),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: t.errorInk,
                  ),
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
