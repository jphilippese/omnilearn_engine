import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../parent/data/parent_settings_repository.dart';
import '../../parent/presentation/pin_screen.dart';
import '../../session/app_session.dart';
import '../data/profile_repository.dart';
import '../domain/avatars.dart';
import 'learner_home_screen.dart';

/// Écran d'accueil : choix du profil (sans e-mail) + accès parent.
class ProfileSelectionScreen extends ConsumerWidget {
  const ProfileSelectionScreen({super.key});

  void _openParentArea(BuildContext context, WidgetRef ref) {
    final hasPin = ref.read(parentSettingsProvider).valueOrNull != null;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PinScreen(
          mode: hasPin ? PinScreenMode.verify : PinScreenMode.setup,
        ),
      ),
    );
  }

  void _openProfile(
    BuildContext context,
    WidgetRef ref,
    LearnerProfileRow profile,
  ) {
    ref.read(activeProfileIdProvider.notifier).state = profile.profileId;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LearnerHomeScreen(profileId: profile.profileId),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profilesAsync = ref.watch(profilesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          TextButton.icon(
            key: const Key('open_parent_area'),
            onPressed: () => _openParentArea(context, ref),
            icon: const Icon(Icons.lock_outline),
            label: Text(l10n.parentArea),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.whoIsLearning,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: profilesAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(child: Text('$e')),
                  data: (profiles) => profiles.isEmpty
                      ? Center(
                          child: Text(
                            l10n.noProfilesYet,
                            key: const Key('no_profiles'),
                            textAlign: TextAlign.center,
                          ),
                        )
                      : GridView.extent(
                          maxCrossAxisExtent: 180,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          children: [
                            for (final profile in profiles)
                              _ProfileTile(
                                profile: profile,
                                onTap: () =>
                                    _openProfile(context, ref, profile),
                              ),
                          ],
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

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({required this.profile, required this.onTap});

  final LearnerProfileRow profile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: Key('profile_${profile.profileId}'),
          onTap: onTap,
          // Réduit plutôt que de déborder quand le texte est agrandi.
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: FittedBox(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    Avatars.glyph(profile.avatarId),
                    style: const TextStyle(fontSize: 56),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    profile.displayName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}
