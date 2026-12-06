import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../database/enums.dart';

/// Lecture vocale (FR-12) : abstraction testable de la voix système.
abstract interface class SpeechService {
  /// Lit [text] (déjà verbalisé) dans [locale]. Renvoie `false` si aucune
  /// voix locale n'est disponible : l'appelant reste alors silencieux.
  Future<bool> speak(String text, AppLocale locale);

  Future<void> stop();
}

/// Voix du système d'exploitation via `flutter_tts`, **hors-ligne
/// uniquement** : les voix qui exigent le réseau (`network_required`) sont
/// écartées ; sans voix locale pour la langue, rien n'est lu.
class SystemSpeechService implements SpeechService {
  SystemSpeechService({FlutterTts Function()? create})
      : _create = create ?? FlutterTts.new;

  final FlutterTts Function() _create;
  FlutterTts? _tts;

  /// Voix retenue par langue (null = aucune voix locale).
  final _voices = <AppLocale, Map<String, String>?>{};

  /// Débit adapté aux enfants (1.0 = normal sur iOS, 0.5 sur Android).
  static const speechRate = 0.45;

  static const _preferredTags = {
    AppLocale.en: ['en-gb', 'en-us'],
    AppLocale.fr: ['fr-fr', 'fr-ca'],
    AppLocale.es: ['es-es', 'es-mx', 'es-us'],
  };

  FlutterTts get _engine => _tts ??= _create();

  @override
  Future<bool> speak(String text, AppLocale locale) async {
    if (text.trim().isEmpty) return false;
    try {
      final voice = _voices.containsKey(locale)
          ? _voices[locale]
          : _voices[locale] = await _pickOfflineVoice(locale);
      if (voice == null) return false;
      final tts = _engine;
      await tts.stop();
      await tts.setVoice(voice);
      await tts.setSpeechRate(speechRate);
      await tts.speak(text);
      return true;
    } on Object catch (e) {
      // Pas de moteur TTS (tests, appareil sans synthèse vocale).
      debugPrint('OmniLearn : lecture vocale indisponible : $e');
      return false;
    }
  }

  Future<Map<String, String>?> _pickOfflineVoice(AppLocale locale) async {
    final raw = await _engine.getVoices;
    if (raw is! List) return null;
    return selectOfflineVoice(raw, locale);
  }

  /// Choisit une voix locale pour [locale] parmi celles du moteur.
  @visibleForTesting
  static Map<String, String>? selectOfflineVoice(
    List<Object?> voices,
    AppLocale locale,
  ) {
    Map<String, String>? best;
    var bestRank = 1 << 30;
    final preferred = _preferredTags[locale]!;
    for (final v in voices) {
      if (v is! Map) continue;
      final name = v['name'];
      final rawLocale = v['locale'];
      if (name is! String || rawLocale is! String) continue;
      final tag = rawLocale.toLowerCase().replaceAll('_', '-');
      if (!tag.startsWith(locale.code)) continue;
      final network = '${v['network_required'] ?? '0'}'.toLowerCase();
      if (network == '1' || network == 'true') continue;
      final index = preferred.indexOf(tag);
      final rank = index < 0 ? preferred.length : index;
      if (rank < bestRank) {
        bestRank = rank;
        best = {'name': name, 'locale': rawLocale};
      }
    }
    return best;
  }

  @override
  Future<void> stop() async {
    final tts = _tts;
    if (tts == null) return;
    try {
      await tts.stop();
    } on Object {
      // Moteur absent : rien à arrêter.
    }
  }
}

final speechServiceProvider = Provider<SpeechService>((ref) {
  final service = SystemSpeechService();
  ref.onDispose(service.stop);
  return service;
});
