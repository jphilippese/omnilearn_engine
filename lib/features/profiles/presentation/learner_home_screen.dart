import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../session/app_session.dart';
import '../data/profile_repository.dart';
import '../domain/avatars.dart';

/// Accueil d'un apprenant, affiché dans SA langue d'apprentissage.
class LearnerHomeScreen extends ConsumerWidget {
  const LearnerHomeScreen({super.key, required this.profileId});

  final String profileId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profiles = ref.watch(profilesProvider).valueOrNull ?? const [];
    final matches = profiles.where((p) => p.profileId == profileId);
    final profile = matches.isEmpty ? null : matches.first;

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) ref.read(activeProfileIdProvider.notifier).state = null;
      },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(
            key: const Key('back_to_profiles'),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: Text(l10n.appTitle),
        ),
        body: Center(
          child: profile == null
              ? const CircularProgressIndicator()
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      Avatars.glyph(profile.avatarId),
                      style: const TextStyle(fontSize: 72),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.hello(profile.displayName),
                      key: const Key('learner_greeting'),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(l10n.learnerHomeSoon),
                  ],
                ),
        ),
      ),
    );
  }
}
