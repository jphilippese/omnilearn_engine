import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/omni_theme_data.dart';
import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../profiles/data/profile_repository.dart';
import '../../profiles/domain/avatars.dart';
import '../../session/app_session.dart';
import '../../session/domain/learning_item.dart';
import '../data/family_club_repository.dart';
import '../domain/family_club.dart';

/// Libellé localisé d'un encouragement du catalogue.
String kudosLabel(AppLocalizations l10n, KudosMessage m) => switch (m) {
      KudosMessage.wellDone => l10n.kudosWellDone,
      KudosMessage.keepGoing => l10n.kudosKeepGoing,
      KudosMessage.proudOfYou => l10n.kudosProudOfYou,
      KudosMessage.greatTeamwork => l10n.kudosGreatTeamwork,
      KudosMessage.niceStreak => l10n.kudosNiceStreak,
      KudosMessage.youCanDoIt => l10n.kudosYouCanDoIt,
    };

/// Club Famille sur l'accueil partagé : défi coopératif de la semaine et
/// mur des exploits (chronologique, sans classement).
class FamilyClubSection extends ConsumerWidget {
  const FamilyClubSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final board = ref.watch(familyClubBoardProvider).valueOrNull;
    if (board == null || board.isEmpty) return const SizedBox.shrink();
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = ref.watch(appLocaleProvider);
    final names = {for (final m in board.members) m.profileId: m};
    final challenge = board.challenge;

    String text(Achievement a) {
      final name = names[a.profileId]?.displayName ?? '';
      final concept = a.conceptId == null
          ? ''
          : LearningItem.decodeI18n(
                board.conceptNamesJson[a.conceptId] ?? '{}',
              )[locale.code] ??
              a.conceptId!;
      return switch (a.kind) {
        AchievementKind.conceptMastered => l10n.clubMastered(name, concept),
        AchievementKind.postTestPassed => l10n.clubPostTest(name, concept),
        AchievementKind.streak => l10n.clubStreak(name, a.days ?? 0),
        AchievementKind.familyChallenge => l10n.clubFamilyGoal,
      };
    }

    final canKudos = board.members.length >= 2;
    return Column(
      key: const Key('family_club'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Wrap : à texte agrandi ×2, le bouton passe sous le titre.
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(l10n.clubTitle, style: theme.textTheme.titleLarge),
            if (canKudos)
              TextButton.icon(
                key: const Key('club_send_kudos'),
                onPressed: () => showKudosSheet(context, board),
                icon: const Icon(Icons.favorite_outline),
                label: Text(l10n.clubSendKudos),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Card(
          key: const Key('family_challenge'),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.clubChallengeTitle,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: challenge.fraction,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(5),
                  semanticsLabel: l10n.clubChallengeTitle,
                  semanticsValue: l10n.clubChallengeProgress(
                    challenge.progress,
                    challenge.goal,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  challenge.reached
                      ? l10n.clubChallengeReached
                      : l10n.clubChallengeProgress(
                          challenge.progress,
                          challenge.goal,
                        ),
                  key: const Key('family_challenge_progress'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(l10n.clubWallTitle, style: theme.textTheme.titleMedium),
        if (board.wall.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(l10n.clubWallEmpty, key: const Key('club_wall_empty')),
          ),
        for (final a in board.wall)
          ListTile(
            key: Key('wall_${a.id}'),
            contentPadding: EdgeInsets.zero,
            leading: Text(
              a.profileId == null
                  ? '🏆'
                  : Avatars.glyph(names[a.profileId]?.avatarId ?? ''),
              style: TextStyle(fontSize: context.omni.avatarSmall),
            ),
            title: Text(text(a)),
            trailing: canKudos && a.profileId != null
                ? IconButton(
                    key: Key('kudos_${a.id}'),
                    tooltip: l10n.clubKudosTo(names[a.profileId]!.displayName),
                    icon: const Icon(Icons.favorite_outline),
                    onPressed: () =>
                        showKudosSheet(context, board, to: a.profileId),
                  )
                : null,
          ),
      ],
    );
  }
}

/// Envoi d'un kudos : destinataire, expéditeur puis encouragement choisis
/// parmi des boutons. Aucun champ de texte.
Future<void> showKudosSheet(
  BuildContext context,
  FamilyClubBoard board, {
  String? to,
}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _KudosSheet(board: board, initialTo: to),
    );

class _KudosSheet extends ConsumerStatefulWidget {
  const _KudosSheet({required this.board, this.initialTo});

  final FamilyClubBoard board;
  final String? initialTo;

  @override
  ConsumerState<_KudosSheet> createState() => _KudosSheetState();
}

class _KudosSheetState extends ConsumerState<_KudosSheet> {
  late String? _to = widget.initialTo;
  String? _from;
  bool _sending = false;

  Future<void> _send(KudosMessage message) async {
    final to = _to;
    final from = _from;
    if (to == null || from == null) return;
    setState(() => _sending = true);
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    await ref.read(familyClubRepositoryProvider).sendKudos(
          fromProfileId: from,
          toProfileId: to,
          message: message,
        );
    final name =
        widget.board.members.firstWhere((m) => m.profileId == to).displayName;
    navigator.pop();
    messenger.showSnackBar(SnackBar(content: Text(l10n.clubKudosSent(name))));
  }

  Widget _chooser(
    String title,
    String keyPrefix,
    String? selected,
    Iterable<LearnerProfileRow> profiles,
    ValueChanged<String> onSelected,
  ) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final p in profiles)
                ChoiceChip(
                  key: Key('${keyPrefix}_${p.profileId}'),
                  avatar: Text(Avatars.glyph(p.avatarId)),
                  label: Text(p.displayName),
                  selected: p.profileId == selected,
                  onSelected: (_) => onSelected(p.profileId),
                ),
            ],
          ),
          const SizedBox(height: 12),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final members = widget.board.members;
    final ready = _to != null && _from != null && !_sending;
    return SafeArea(
      child: SingleChildScrollView(
        key: const Key('kudos_sheet'),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _chooser(
              l10n.clubSendKudos,
              'kudos_to',
              _to,
              members,
              (id) => setState(() {
                _to = id;
                if (_from == id) _from = null;
              }),
            ),
            _chooser(
              l10n.clubKudosFrom,
              'kudos_from',
              _from,
              members.where((m) => m.profileId != _to),
              (id) => setState(() => _from = id),
            ),
            Text(
              l10n.clubKudosPick,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            for (final m in KudosMessage.values)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: OutlinedButton(
                  key: Key('kudos_msg_${m.code}'),
                  onPressed: ready ? () => _send(m) : null,
                  child: Text('${m.emoji}  ${kudosLabel(l10n, m)}'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Encouragements reçus, sur l'accueil de l'enfant (hors Éveil).
class KudosInbox extends ConsumerWidget {
  const KudosInbox({super.key, required this.profileId});

  final String profileId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kudos = ref.watch(unseenKudosProvider(profileId)).valueOrNull;
    if (kudos == null || kudos.isEmpty) return const SizedBox.shrink();
    final l10n = context.l10n;
    final profiles = {
      for (final p in ref.watch(profilesProvider).valueOrNull ??
          const <LearnerProfileRow>[])
        p.profileId: p,
    };
    return Card(
      key: const Key('kudos_inbox'),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.kudosReceivedTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            for (final k in kudos.take(5))
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  '${k.message.emoji}  ${l10n.kudosReceivedFrom(
                    profiles[k.fromProfileId]?.displayName ?? '?',
                    kudosLabel(l10n, k.message),
                  )}',
                ),
              ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                key: const Key('kudos_thanks'),
                onPressed: () async {
                  await ref
                      .read(familyClubRepositoryProvider)
                      .markKudosSeen(profileId);
                  ref.invalidate(unseenKudosProvider(profileId));
                },
                child: Text(l10n.kudosThanks),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Série de régularité d'un profil, pour sa tuile (vide si aucune).
class StreakBadge extends ConsumerWidget {
  const StreakBadge({super.key, required this.profileId});

  final String profileId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final streak = ref
        .watch(familyClubBoardProvider)
        .valueOrNull
        ?.streaks[profileId]
        ?.current;
    if (streak == null || streak == 0) return const SizedBox.shrink();
    return Semantics(
      label: context.l10n.clubStreakBadge(streak),
      excludeSemantics: true,
      child: Text('🔥 $streak', key: Key('streak_$profileId')),
    );
  }
}
