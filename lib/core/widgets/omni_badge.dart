import 'package:flutter/material.dart';

import '../theme/omni_theme_data.dart';

/// Ton d'un badge : chaque couple fond/texte atteint WCAG AA.
enum BadgeTone { primary, accent, success, highlight }

/// Pastille courte (« Tu en es ici », « Devoir », « Maîtrisé ») : icône +
/// libellé, jamais la couleur seule.
class OmniBadge extends StatelessWidget {
  const OmniBadge({
    super.key,
    required this.label,
    required this.icon,
    this.tone = BadgeTone.primary,
  });

  final String label;
  final IconData icon;
  final BadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final omni = context.omni;
    final p = omni.palette;
    final (bg, fg) = switch (tone) {
      BadgeTone.primary => (p.primaryContainer, p.onPrimaryContainer),
      BadgeTone.accent => (p.accentContainer, p.onAccentContainer),
      BadgeTone.success => (p.successContainer, p.onSuccessContainer),
      BadgeTone.highlight => (p.badgeContainer, p.onBadgeContainer),
    };
    final style = Theme.of(context).textTheme.labelMedium?.copyWith(color: fg);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: omni.spacing.s,
        vertical: omni.spacing.xs / 2,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(omni.radiusControl),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: (style?.fontSize ?? 14) * 1.1, color: fg),
          SizedBox(width: omni.spacing.xs),
          Flexible(child: Text(label, style: style)),
        ],
      ),
    );
  }
}
