import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../data/parent_settings_repository.dart';

enum PinCheckResult { accepted, rejected, lockedOut }

class ParentAuthState {
  const ParentAuthState({
    this.unlocked = false,
    this.failedAttempts = 0,
    this.lockedUntil,
  });

  final bool unlocked;
  final int failedAttempts;
  final DateTime? lockedUntil;

  ParentAuthState copyWith({
    bool? unlocked,
    int? failedAttempts,
    DateTime? Function()? lockedUntil,
  }) =>
      ParentAuthState(
        unlocked: unlocked ?? this.unlocked,
        failedAttempts: failedAttempts ?? this.failedAttempts,
        lockedUntil: lockedUntil != null ? lockedUntil() : this.lockedUntil,
      );
}

/// Accès à l'espace parent derrière le code PIN, avec temporisation après
/// [maxAttempts] échecs consécutifs.
class ParentAuthController extends Notifier<ParentAuthState> {
  static const maxAttempts = 5;
  static const lockoutDuration = Duration(seconds: 30);

  @override
  ParentAuthState build() => const ParentAuthState();

  DateTime _now() => ref.read(clockProvider)();

  /// Secondes restantes de blocage (0 si non bloqué).
  int remainingLockoutSeconds() {
    final until = state.lockedUntil;
    if (until == null) return 0;
    final remaining = until.difference(_now());
    return remaining.isNegative ? 0 : (remaining.inMilliseconds / 1000).ceil();
  }

  Future<PinCheckResult> submit(String pin) async {
    if (remainingLockoutSeconds() > 0) return PinCheckResult.lockedOut;
    final ok = await ref.read(parentSettingsRepositoryProvider).verifyPin(pin);
    if (ok) {
      state = const ParentAuthState(unlocked: true);
      return PinCheckResult.accepted;
    }
    final failures = state.failedAttempts + 1;
    if (failures >= maxAttempts) {
      state = state.copyWith(
        failedAttempts: 0,
        lockedUntil: () => _now().add(lockoutDuration),
      );
      return PinCheckResult.lockedOut;
    }
    state = state.copyWith(failedAttempts: failures, lockedUntil: () => null);
    return PinCheckResult.rejected;
  }

  /// Déverrouille après la création initiale du PIN.
  void unlockAfterSetup() => state = const ParentAuthState(unlocked: true);

  void lock() => state = const ParentAuthState();
}

final parentAuthProvider =
    NotifierProvider<ParentAuthController, ParentAuthState>(
  ParentAuthController.new,
);
