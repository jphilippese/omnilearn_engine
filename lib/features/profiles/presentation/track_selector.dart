import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/enums.dart';
import '../../../core/l10n/l10n.dart';
import '../../session/data/learning_repository.dart';
import '../domain/profile_draft.dart';

/// Parcours dédiés présents dans ce build (vide sans l'interrupteur).
final availableDedicatedTracksProvider = FutureProvider<List<LearningTrack>>(
  (ref) => ref.watch(learningRepositoryProvider).availableDedicatedTracks(),
);

/// Choix du parcours (Sprint A) : affiché seulement si un parcours dédié
/// existe dans ce build et que la tranche d'âge l'autorise.
class TrackSelector extends ConsumerWidget {
  const TrackSelector({
    super.key,
    required this.ageBand,
    required this.selected,
    required this.onChanged,
    required this.section,
  });

  final AgeBand ageBand;
  final LearningTrack selected;
  final ValueChanged<LearningTrack> onChanged;

  /// Mise en page de section de l'écran hôte (titre + contenu).
  final Widget Function(String title, Widget child) section;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dedicated =
        ref.watch(availableDedicatedTracksProvider).valueOrNull ?? const [];
    if (dedicated.isEmpty || !ProfileDraft.allowsDedicatedTrack(ageBand)) {
      return const SizedBox.shrink();
    }
    final l10n = context.l10n;
    return section(
      l10n.learningTrack,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final track in [LearningTrack.core, ...dedicated])
                ChoiceChip(
                  key: Key('track_${track.code}'),
                  label: Text(l10n.trackLabel(track)),
                  selected: selected == track,
                  onSelected: (_) => onChanged(track),
                ),
            ],
          ),
          if (selected.isDedicated)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                l10n.trackDedicatedInfo,
                key: const Key('track_info'),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
        ],
      ),
    );
  }
}
