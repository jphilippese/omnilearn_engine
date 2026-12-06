import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/core/tts/math_verbalizer.dart';
import 'package:omnilearn_engine/core/tts/number_words.dart';
import 'package:omnilearn_engine/core/tts/speech_service.dart';

void main() {
  const fr = MathVerbalizer(AppLocale.fr);
  const en = MathVerbalizer(AppLocale.en);
  const es = MathVerbalizer(AppLocale.es);

  group('NumberWords', () {
    test('français : règles des dizaines, cents et mille', () {
      String w(int n) => NumberWords.cardinal(n, AppLocale.fr);
      expect(w(0), 'zéro');
      expect(w(21), 'vingt et un');
      expect(w(71), 'soixante et onze');
      expect(w(77), 'soixante-dix-sept');
      expect(w(80), 'quatre-vingts');
      expect(w(91), 'quatre-vingt-onze');
      expect(w(200), 'deux cents');
      expect(w(1000), 'mille');
      expect(w(200000), 'deux cent mille');
      expect(w(80000), 'quatre-vingt mille');
      expect(w(2500), 'deux mille cinq cents');
      expect(w(1000000), 'un million');
      expect(w(-5), 'moins cinq');
    });

    test('anglais et espagnol', () {
      expect(NumberWords.cardinal(58, AppLocale.en), 'fifty-eight');
      expect(NumberWords.cardinal(1250, AppLocale.en),
          'one thousand two hundred fifty');
      expect(NumberWords.cardinal(21, AppLocale.es), 'veintiuno');
      expect(NumberWords.cardinal(100, AppLocale.es), 'cien');
      expect(
          NumberWords.cardinal(145, AppLocale.es), 'ciento cuarenta y cinco');
      expect(NumberWords.cardinal(21000, AppLocale.es), 'veintiún mil');
    });
  });

  group('MathVerbalizer', () {
    test('décimaux avec le séparateur de la langue', () {
      expect(fr.verbalize('3,14'), 'trois virgule quatorze');
      expect(fr.verbalize('0,05'), 'zéro virgule zéro cinq');
      expect(en.verbalize('3.14'), 'three point one four');
      expect(es.verbalize('3,14'), 'tres coma catorce');
      expect(fr.number('2.5'), 'deux virgule cinq');
      expect(en.number('-1.5'), 'minus one point five');
    });

    test('fractions lues comme un enseignant', () {
      expect(fr.verbalize('3/4'), 'trois quarts');
      expect(fr.verbalize('1/2'), 'un demi');
      expect(fr.verbalize('2/3'), 'deux tiers');
      expect(fr.verbalize('5/8'), 'cinq huitièmes');
      expect(en.verbalize('3/4'), 'three quarters');
      expect(en.verbalize('1/3'), 'one third');
      expect(es.verbalize('1/2'), 'un medio');
      expect(es.verbalize('3/8'), 'tres octavos');
      expect(fr.verbalize('7/20'), 'sept sur vingt');
      expect(fr.verbalize('x/4'), 'x sur quatre');
    });

    test('unités simples et composées, accord du pluriel', () {
      expect(fr.verbalize('90 km/h'), 'quatre-vingt-dix kilomètres par heure');
      expect(en.verbalize('in m/s'), 'in metres per second');
      expect(fr.verbalize('1 m'), 'un mètre');
      expect(fr.verbalize('1,5 m'), 'un virgule cinq mètre');
      expect(en.verbalize('1.5 m'), 'one point five metres');
      expect(fr.verbalize('58,44 g/mol'),
          'cinquante-huit virgule quarante-quatre grammes par mole');
      expect(fr.verbalize('3/4 h'), "trois quarts d'heure");
      expect(fr.verbalize('28 €'), 'vingt-huit euros');
      expect(fr.verbalize('en mol'), 'en moles');
    });

    test('équation complète, mots composés intacts', () {
      expect(
        fr.verbalize('Résous 2x − 3 = 11.'),
        'Résous deux x moins trois égale onze.',
      );
      expect(en.verbalize('3 × 4 ÷ 2'), 'three times four divided by two');
      expect(fr.verbalize('-5 + 2'), 'moins cinq plus deux');
      expect(
        fr.verbalize('Combien de moles y a-t-il ?'),
        'Combien de moles y a-t-il ?',
      );
      expect(fr.verbalize('Étape s1'), 'Étape s1');
    });
  });

  group('SystemSpeechService.selectOfflineVoice', () {
    test('écarte les voix réseau et préfère la variante attendue', () {
      final voice = SystemSpeechService.selectOfflineVoice([
        {'name': 'fr-net', 'locale': 'fr-FR', 'network_required': '1'},
        {'name': 'fr-ca', 'locale': 'fr-CA', 'network_required': '0'},
        {'name': 'fr-fr', 'locale': 'fr_FR', 'network_required': '0'},
        {'name': 'en', 'locale': 'en-US'},
      ], AppLocale.fr);
      expect(voice, {'name': 'fr-fr', 'locale': 'fr_FR'});
    });

    test('aucune voix locale : null (rien ne sera lu)', () {
      expect(
        SystemSpeechService.selectOfflineVoice([
          {'name': 'es-net', 'locale': 'es-ES', 'network_required': '1'},
          'invalide',
        ], AppLocale.es),
        isNull,
      );
    });
  });
}
