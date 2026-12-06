import 'package:flutter/material.dart';

import '../database/enums.dart';
import '../l10n/l10n.dart';
import 'math_verbalizer.dart';
import 'speech_service.dart';

/// Lecteur vocal d'une séance : verbalise puis lit dans la langue
/// d'apprentissage du profil.
class ReadAloudController {
  ReadAloudController({required this.service, required this.locale});

  final SpeechService service;
  final AppLocale locale;

  MathVerbalizer get verbalizer => MathVerbalizer(locale);

  /// Lit [text] ; `false` si aucune voix locale n'est disponible.
  Future<bool> read(String text) =>
      service.speak(verbalizer.verbalize(text), locale);

  Future<void> stop() => service.stop();
}

/// Rend la lecture vocale disponible aux widgets descendants (gabarits,
/// glossaire). Absent ou `tts_enabled = false` : aucun bouton « écouter ».
class ReadAloud extends InheritedWidget {
  const ReadAloud({super.key, required this.controller, required super.child});

  final ReadAloudController controller;

  static ReadAloudController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ReadAloud>()?.controller;

  @override
  bool updateShouldNotify(ReadAloud oldWidget) =>
      controller != oldWidget.controller;
}

/// Bouton « écouter » : invisible hors d'un [ReadAloud].
class SpeakButton extends StatelessWidget {
  const SpeakButton({super.key, required this.text, this.size = 24});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) {
    final controller = ReadAloud.maybeOf(context);
    if (controller == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    return IconButton(
      tooltip: l10n.readAloud,
      iconSize: size,
      // Cible tactile d'au moins 48 dp (T4.5), même avec une petite icône.
      constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
      icon: const Icon(Icons.volume_up_outlined),
      onPressed: () async {
        final messenger = ScaffoldMessenger.maybeOf(context);
        final ok = await controller.read(text);
        if (!ok) {
          messenger
            ?..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(l10n.readAloudUnavailable)));
        }
      },
    );
  }
}
