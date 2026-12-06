import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/onboarding/data/app_settings_repository.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/profiles/presentation/profile_selection_screen.dart';

/// Racine de navigation : choix du mode au premier lancement (T6.1), puis
/// sélection des profils.
class AppEntry extends ConsumerWidget {
  const AppEntry({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ref.watch(usageModeProvider).when(
            loading: () => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
            data: (mode) => mode == null
                ? const OnboardingScreen()
                : const ProfileSelectionScreen(),
          );
}
