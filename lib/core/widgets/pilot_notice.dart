import 'package:flutter/material.dart';

import '../l10n/l10n.dart';

/// Mention bêta du pilote (TP.2) : discrète, toujours lisible, jamais
/// interactive. Rappelle que le contenu est vérifié par l'équipe et que la
/// relecture par des enseignants est en cours.
class PilotNotice extends StatelessWidget {
  const PilotNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    return Semantics(
      container: true,
      child: Padding(
        key: const Key('pilot_notice'),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(
              child: Icon(Icons.science_outlined, size: 18, color: color),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                context.l10n.pilotNotice,
                style: theme.textTheme.bodySmall?.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
