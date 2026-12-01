import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../domain/models/textbook_page.dart';
import '../../../../domain/models/tutor_language.dart';
import '../../../core/theme/shiksh_tokens.dart';
import '../view_models/tutor_view_model.dart';

/// Left rail (or top strip on compact screens) for textbook page capture,
/// live `XFile` byte preview, and curriculum sample starters.
class TextbookRail extends StatelessWidget {
  const TextbookRail({
    super.key,
    required this.viewModel,
    this.compact = false,
  });

  final TutorViewModel viewModel;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;
    final lang = viewModel.language;
    final page = viewModel.activePage;

    return Container(
      decoration: BoxDecoration(
        color: t.surfaceElevated,
        borderRadius: BorderRadius.circular(ShikshRadii.lg),
        border: Border.all(color: t.inkHairline),
      ),
      padding: const EdgeInsets.all(ShikshSpace.base),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _railTitle(lang),
                  style: textTheme.titleMedium,
                ),
              ),
              if (page != null)
                IconButton(
                  tooltip: 'Clear textbook page',
                  onPressed: viewModel.clearActivePage,
                  icon: Icon(Icons.close_rounded, color: t.inkSecondary),
                  constraints: const BoxConstraints(
                    minWidth: 44,
                    minHeight: 44,
                  ),
                ),
            ],
          ),
          const SizedBox(height: ShikshSpace.sm),
          if (page == null)
            _EmptyDropzone(
              language: lang,
              isPicking: viewModel.isPickingImage,
              onUpload: () => viewModel.pickTextbookImage(ImageSource.gallery),
              onCamera: () => viewModel.pickTextbookImage(ImageSource.camera),
            )
          else
            _PagePreviewWell(
              page: page,
              compact: compact,
              isExplaining: viewModel.isExplaining,
              explainLabel: lang.explainAction,
              quizLabel: lang.quizAction,
              onReexplain: viewModel.explainActivePage,
              onOpenQuiz: () {
                viewModel.setWorkspaceMode(WorkspaceMode.quiz);
                viewModel.generateQuiz();
              },
              onZoom: () => _showZoomDialog(context, page),
            ),
          const SizedBox(height: ShikshSpace.base),
          Divider(height: 1, color: t.inkHairline),
          const SizedBox(height: ShikshSpace.md),
          Text(
            _samplesHeading(lang),
            style: textTheme.labelLarge?.copyWith(color: t.inkSecondary),
          ),
          const SizedBox(height: ShikshSpace.sm),
          Wrap(
            spacing: ShikshSpace.sm,
            runSpacing: ShikshSpace.sm,
            children: [
              _SampleTopicChip(
                label: lang.sampleTopics[0],
                icon: Icons.eco_outlined,
                selected: page?.sampleKey == 'photosynthesis',
                onTap: () => viewModel.loadSamplePage('photosynthesis'),
              ),
              _SampleTopicChip(
                label: lang.sampleTopics[1],
                icon: Icons.bolt_outlined,
                selected: page?.sampleKey == 'ohms_law',
                onTap: () => viewModel.loadSamplePage('ohms_law'),
              ),
              _SampleTopicChip(
                label: lang.sampleTopics[2],
                icon: Icons.square_foot_outlined,
                selected: page?.sampleKey == 'pythagoras',
                onTap: () => viewModel.loadSamplePage('pythagoras'),
              ),
            ],
          ),
          if (!compact) ...[
            const SizedBox(height: ShikshSpace.base),
            Divider(height: 1, color: t.inkHairline),
            const SizedBox(height: ShikshSpace.md),
            Text(
              _quickDoubtsHeading(lang),
              style: textTheme.labelLarge?.copyWith(color: t.inkSecondary),
            ),
            const SizedBox(height: ShikshSpace.sm),
            for (final prompt in lang.quickPrompts) ...[
              _QuickPromptButton(
                prompt: prompt,
                onTap: () => viewModel.askQuickDoubt(prompt),
              ),
              const SizedBox(height: ShikshSpace.sm),
            ],
          ],
        ],
      ),
    );
  }

  void _showZoomDialog(BuildContext context, TextbookPage page) {
    final t = ShikshTokens.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: t.surfaceElevated,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ShikshRadii.lg),
          side: BorderSide(color: t.inkHairline),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 880, maxHeight: 680),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: ShikshSpace.base,
                  vertical: ShikshSpace.sm,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        page.fileName,
                        style: Theme.of(dialogContext).textTheme.titleMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close preview',
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: t.inkHairline),
              Flexible(
                child: InteractiveViewer(
                  minScale: 0.8,
                  maxScale: 4.0,
                  child: Padding(
                    padding: const EdgeInsets.all(ShikshSpace.base),
                    child: Image.memory(page.bytes, fit: BoxFit.contain),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _railTitle(TutorLanguage lang) => switch (lang) {
    TutorLanguage.marathi => 'पाठ्यपुस्तक पान',
    TutorLanguage.hindi => 'पाठ्यपुस्तक पेज',
    TutorLanguage.english => 'Textbook Page',
  };

  String _samplesHeading(TutorLanguage lang) => switch (lang) {
    TutorLanguage.marathi => 'नमुना धडे वापरून पहा',
    TutorLanguage.hindi => 'नमूना पाठ आज़माएं',
    TutorLanguage.english => 'Try a sample curriculum page',
  };

  String _quickDoubtsHeading(TutorLanguage lang) => switch (lang) {
    TutorLanguage.marathi => 'झटपट शंका विचारा',
    TutorLanguage.hindi => 'त्वरित प्रश्न पूछें',
    TutorLanguage.english => 'Quick doubt starters',
  };
}

class _EmptyDropzone extends StatelessWidget {
  const _EmptyDropzone({
    required this.language,
    required this.isPicking,
    required this.onUpload,
    required this.onCamera,
  });

  final TutorLanguage language;
  final bool isPicking;
  final VoidCallback onUpload;
  final VoidCallback onCamera;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(ShikshSpace.lg),
      decoration: BoxDecoration(
        color: t.surfaceRecessed,
        borderRadius: BorderRadius.circular(ShikshRadii.md),
        border: Border.all(color: t.inkHairline),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: t.tealTint,
              borderRadius: BorderRadius.circular(ShikshRadii.md),
            ),
            child: Icon(
              Icons.document_scanner_outlined,
              color: t.tealPrimary,
              size: 24,
            ),
          ),
          const SizedBox(height: ShikshSpace.md),
          Text(
            language.welcomeHeadline,
            style: textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: ShikshSpace.xs),
          Text(
            language.welcomeSubhead,
            style: textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: ShikshSpace.base),
          Wrap(
            spacing: ShikshSpace.sm,
            runSpacing: ShikshSpace.sm,
            alignment: WrapAlignment.center,
            children: [
              FilledButton.icon(
                onPressed: isPicking ? null : onUpload,
                icon: isPicking
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.upload_file_outlined, size: 18),
                label: Text(language.uploadCta),
              ),
              OutlinedButton.icon(
                onPressed: isPicking ? null : onCamera,
                icon: const Icon(Icons.photo_camera_outlined, size: 18),
                label: Text(language.cameraCta),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PagePreviewWell extends StatelessWidget {
  const _PagePreviewWell({
    required this.page,
    required this.compact,
    required this.isExplaining,
    required this.explainLabel,
    required this.quizLabel,
    required this.onReexplain,
    required this.onOpenQuiz,
    required this.onZoom,
  });

  final TextbookPage page;
  final bool compact;
  final bool isExplaining;
  final String explainLabel;
  final String quizLabel;
  final VoidCallback onReexplain;
  final VoidCallback onOpenQuiz;
  final VoidCallback onZoom;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            color: t.surfaceRecessed,
            borderRadius: BorderRadius.circular(ShikshRadii.md),
            border: Border.all(color: t.inkHairline),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              Semantics(
                label: 'Preview of textbook page ${page.fileName}',
                image: true,
                child: SizedBox(
                  height: compact ? 156 : 210,
                  width: double.infinity,
                  child: Image.memory(page.bytes, fit: BoxFit.contain),
                ),
              ),
              Positioned(
                right: 8,
                bottom: 8,
                child: Material(
                  color: t.surfaceElevated.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(ShikshRadii.sm),
                  child: IconButton(
                    tooltip: 'Zoom textbook page',
                    onPressed: onZoom,
                    icon: Icon(Icons.zoom_in_rounded, color: t.inkPrimary),
                    constraints: const BoxConstraints(
                      minWidth: 44,
                      minHeight: 44,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: ShikshSpace.sm),
        Row(
          children: [
            Expanded(
              child: Text(
                '${page.fileName} (${page.sizeKb} KB)',
                style: textTheme.bodyMedium?.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: ShikshSpace.md),
        Wrap(
          spacing: ShikshSpace.sm,
          runSpacing: ShikshSpace.sm,
          children: [
            FilledButton.icon(
              onPressed: isExplaining ? null : onReexplain,
              icon: isExplaining
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.auto_stories_outlined, size: 18),
              label: Text(explainLabel),
            ),
            OutlinedButton.icon(
              onPressed: onOpenQuiz,
              icon: const Icon(Icons.quiz_outlined, size: 18),
              label: Text(quizLabel),
            ),
          ],
        ),
      ],
    );
  }
}

class _SampleTopicChip extends StatelessWidget {
  const _SampleTopicChip({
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

    return Material(
      color: selected ? t.tealTint : t.surfaceRecessed,
      borderRadius: BorderRadius.circular(ShikshRadii.sm),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(ShikshRadii.sm),
        child: Container(
          constraints: const BoxConstraints(minHeight: 40),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
                size: 16,
                color: selected ? t.tealPrimary : t.inkSecondary,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: textTheme.bodyMedium?.copyWith(
                    color: t.inkPrimary,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickPromptButton extends StatelessWidget {
  const _QuickPromptButton({
    required this.prompt,
    required this.onTap,
  });

  final String prompt;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: t.paperGround,
      borderRadius: BorderRadius.circular(ShikshRadii.sm),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(ShikshRadii.sm),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(ShikshRadii.sm),
            border: Border.all(color: t.inkHairline),
          ),
          child: Row(
            children: [
              Icon(
                Icons.chat_bubble_outline_rounded,
                size: 16,
                color: t.tealPrimary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  prompt,
                  style: textTheme.bodyMedium?.copyWith(color: t.inkPrimary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
