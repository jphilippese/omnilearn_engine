import 'package:flutter/material.dart';

import '../theme/omni_theme_data.dart';

/// Bandeau coopératif (Défi de la semaine, Objectif de classe) : un
/// encouragement, jamais une menace. Aucune échéance ni perte affichée ;
/// la barre ne fait que progresser.
class ProgressBanner extends StatelessWidget {
  const ProgressBanner({
    super.key,
    required this.title,
    required this.status,
    required this.fraction,
    required this.semanticsValue,
    this.statusKey,
    this.reached = false,
    this.footer,
  });

  final String title;
  final String status;
  final double fraction;
  final String semanticsValue;
  final Key? statusKey;

  /// Objectif atteint : bandeau en ton succès.
  final bool reached;

  /// Contrôles optionnels (réglage de l'objectif par le tuteur).
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final omni = context.omni;
    final p = omni.palette;
    final theme = Theme.of(context);
    final bg = reached ? p.successContainer : p.badgeContainer;
    final fg = reached ? p.onSuccessContainer : p.onBadgeContainer;
    return Card(
      color: bg,
      child: Padding(
        padding: EdgeInsets.all(omni.spacing.l),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  reached ? Icons.celebration_outlined : Icons.groups_outlined,
                  color: fg,
                ),
                SizedBox(width: omni.spacing.s),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(color: fg),
                  ),
                ),
              ],
            ),
            SizedBox(height: omni.spacing.m),
            LinearProgressIndicator(
              value: fraction.clamp(0.0, 1.0),
              minHeight: omni.spacing.m,
              borderRadius: BorderRadius.circular(omni.spacing.m / 2),
              color: reached ? p.success : p.primary,
              backgroundColor: p.card,
              semanticsLabel: title,
              semanticsValue: semanticsValue,
            ),
            SizedBox(height: omni.spacing.s),
            Text(
              status,
              key: statusKey,
              style: theme.textTheme.bodyMedium?.copyWith(color: fg),
            ),
            if (footer != null) ...[
              SizedBox(height: omni.spacing.s),
              footer!,
            ],
          ],
        ),
      ),
    );
  }
}
