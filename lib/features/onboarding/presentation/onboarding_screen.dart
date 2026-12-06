import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../parent/presentation/pin_screen.dart';
import '../data/app_settings_repository.dart';
import 'quick_profile_setup_screen.dart';

/// Premier lancement (T6.1) : choix du mode d'utilisation, à la place du
/// passage obligatoire par le code PIN parent.
class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  void _family(BuildContext context, WidgetRef ref) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PinScreen(
          mode: PinScreenMode.setup,
          // Le mode n'est enregistré qu'une fois le PIN confirmé : un retour
          // arrière ramène au choix du mode.
          onPinCreated: () =>
              ref.read(appSettingsRepositoryProvider).setMode(UsageMode.family),
        ),
      ),
    );
  }

  void _quickSetup(BuildContext context, UsageMode mode) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuickProfileSetupScreen(mode: mode),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    Widget card({
      required String key,
      required IconData icon,
      required String title,
      required String info,
      required VoidCallback onTap,
    }) =>
        Card(
          child: InkWell(
            key: Key(key),
            borderRadius: BorderRadius.circular(12),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(icon, size: 40, color: theme.colorScheme.primary),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(info, style: theme.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ),
        );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              l10n.onboardingTitle,
              key: const Key('onboarding_title'),
              style: theme.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.onboardingSubtitle,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            card(
              key: 'mode_family',
              icon: Icons.family_restroom,
              title: l10n.modeFamilyTitle,
              info: l10n.modeFamilyInfo,
              onTap: () => _family(context, ref),
            ),
            card(
              key: 'mode_solo',
              icon: Icons.person_outline,
              title: l10n.modeSoloTitle,
              info: l10n.modeSoloInfo,
              onTap: () => _quickSetup(context, UsageMode.solo),
            ),
            card(
              key: 'mode_classroom',
              icon: Icons.groups_outlined,
              title: l10n.modeClassTitle,
              info: l10n.modeClassInfo,
              onTap: () => _quickSetup(context, UsageMode.classroom),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.onboardingChangeLater,
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
