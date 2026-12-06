import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/core/tts/speech_service.dart';

/// Voix factice : enregistre ce qui aurait été lu.
class FakeSpeechService implements SpeechService {
  FakeSpeechService({this.available = true});

  /// `false` simule un appareil sans voix hors-ligne.
  final bool available;
  final spoken = <(String, AppLocale)>[];
  int stops = 0;

  List<String> get texts => [for (final s in spoken) s.$1];

  @override
  Future<bool> speak(String text, AppLocale locale) async {
    if (!available) return false;
    spoken.add((text, locale));
    return true;
  }

  @override
  Future<void> stop() async => stops++;
}
