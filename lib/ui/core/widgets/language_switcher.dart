import 'package:flutter/material.dart';

import '../../../domain/models/tutor_language.dart';
import '../theme/shiksh_tokens.dart';

/// Accessible segmented switcher for Marathi, Hindi, and English.
class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final TutorLanguage selected;
  final ValueChanged<TutorLanguage> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: t.surfaceRecessed,
        borderRadius: BorderRadius.circular(ShikshRadii.pill),
        border: Border.all(color: t.inkHairline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final lang in TutorLanguage.values)
            _LanguageSegment(
              language: lang,
              isSelected: lang == selected,
              duration: disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 180),
              onTap: () => onChanged(lang),
            ),
        ],
      ),
    );
  }
}

class _LanguageSegment extends StatelessWidget {
  const _LanguageSegment({
    required this.language,
    required this.isSelected,
    required this.duration,
    required this.onTap,
  });

  final TutorLanguage language;
  final bool isSelected;
  final Duration duration;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: isSelected,
      label: 'Switch tutor language to ${language.englishName}',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(ShikshRadii.pill),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40, minWidth: 48),
            child: AnimatedContainer(
              duration: duration,
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? t.tealPrimary : Colors.transparent,
                borderRadius: BorderRadius.circular(ShikshRadii.pill),
              ),
              alignment: Alignment.center,
              child: Text(
                language.nativeName,
                style: textTheme.labelLarge?.copyWith(
                  color: isSelected ? Colors.white : t.inkPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
