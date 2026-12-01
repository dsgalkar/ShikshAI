import 'package:flutter/material.dart';

import '../theme/shiksh_tokens.dart';

/// Displays runtime AI mode (Live Gemini vs Offline Demo) clearly.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.isLive,
    this.compact = false,
  });

  final bool isLive;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final t = ShikshTokens.of(context);
    final textTheme = Theme.of(context).textTheme;

    final fg = isLive ? t.successInk : t.saffronInk;
    final bg = isLive ? t.successTint : t.saffronTint;
    final border = isLive ? t.successBorder : t.warningBorder;
    final label = isLive
        ? (compact ? 'Gemini Live' : 'Gemini 2.5 Flash · Live')
        : (compact ? 'Demo Mode' : 'Offline-Safe Demo Mode');

    return Semantics(
      label: label,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(ShikshRadii.pill),
          border: Border.all(color: border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: textTheme.labelLarge?.copyWith(
                color: fg,
                fontSize: 12.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
