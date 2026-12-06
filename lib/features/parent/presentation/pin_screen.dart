import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../session/app_session.dart';
import '../data/parent_settings_repository.dart';
import '../domain/parent_auth_controller.dart';
import 'parent_dashboard_screen.dart';
import 'pin_pad.dart';

enum PinScreenMode { setup, verify }

/// Création (avec confirmation) ou saisie du code PIN parent.
class PinScreen extends ConsumerStatefulWidget {
  const PinScreen({
    super.key,
    required this.mode,
    this.onPinCreated,
    this.openDashboard = true,
  });

  final PinScreenMode mode;

  /// Appelé une fois le PIN créé et confirmé (ex. enregistrer le Mode
  /// Famille choisi au premier lancement).
  final Future<void> Function()? onPinCreated;

  /// `false` : l'écran se ferme (résultat `true`) au lieu d'ouvrir l'espace
  /// parent, par exemple quand le PIN est ajouté depuis les Réglages.
  final bool openDashboard;

  @override
  ConsumerState<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends ConsumerState<PinScreen> {
  String? _firstEntry;
  String? _error;
  bool _busy = false;

  Future<void> _onPin(String pin) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (widget.mode == PinScreenMode.setup) {
        await _handleSetup(pin);
      } else {
        await _handleVerify(pin);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _handleSetup(String pin) async {
    final l10n = context.l10n;
    if (_firstEntry == null) {
      setState(() => _firstEntry = pin);
      return;
    }
    if (_firstEntry != pin) {
      setState(() {
        _firstEntry = null;
        _error = l10n.pinMismatch;
      });
      return;
    }
    await ref
        .read(parentSettingsRepositoryProvider)
        .setPin(pin, parentLocale: ref.read(appLocaleProvider));
    await widget.onPinCreated?.call();
    ref.read(parentAuthProvider.notifier).unlockAfterSetup();
    if (!widget.openDashboard) {
      if (mounted) Navigator.of(context).pop(true);
      return;
    }
    _openDashboard();
  }

  Future<void> _handleVerify(String pin) async {
    final l10n = context.l10n;
    final controller = ref.read(parentAuthProvider.notifier);
    final result = await controller.submit(pin);
    switch (result) {
      case PinCheckResult.accepted:
        _openDashboard();
      case PinCheckResult.rejected:
        setState(() => _error = l10n.wrongPin);
      case PinCheckResult.lockedOut:
        setState(
          () => _error = l10n.tooManyAttempts(
            controller.remainingLockoutSeconds(),
          ),
        );
    }
  }

  void _openDashboard() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const ParentDashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final title = switch (widget.mode) {
      PinScreenMode.verify => l10n.enterParentPin,
      PinScreenMode.setup =>
        _firstEntry == null ? l10n.createParentPin : l10n.confirmParentPin,
    };
    return Scaffold(
      appBar: AppBar(title: Text(l10n.parentArea)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.lock_outline, size: 40),
              const SizedBox(height: 12),
              Text(
                title,
                key: const Key('pin_title'),
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 32,
                child: _error == null
                    ? null
                    : Text(
                        _error!,
                        key: const Key('pin_error'),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
              ),
              PinPad(onCompleted: _onPin, enabled: !_busy),
            ],
          ),
        ),
      ),
    );
  }
}
