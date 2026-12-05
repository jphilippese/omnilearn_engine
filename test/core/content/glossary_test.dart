import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/glossary.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';

import '../../helpers/test_database.dart';

void main() {
  const ratioJson = '''
  {
    "en": {"title": "Ratio", "def": "A comparison of two quantities by division.", "reviewer": "parent-en"},
    "fr": {"title": "Rapport", "def": "Comparaison de deux grandeurs par division.", "reviewer": "parent-fr"},
    "es": {"title": "Razón", "def": "Comparación de dos cantidades por división.", "reviewer": "revisor-es"}
  }''';

  test('stocke et relit un terme EN / FR / ES dans glossary_terms', () async {
    final db = openTestDatabase();
    addTearDown(db.close);
    await db.into(db.glossaryTerms).insert(
          GlossaryTermsCompanion.insert(
            termId: 'ratio',
            category: 'proportional_reasoning',
            translationsJson: ratioJson,
          ),
        );

    final row = await db.select(db.glossaryTerms).getSingle();
    final terms = GlossaryTranslations.decode(row.translationsJson);
    expect(terms.forLocale(AppLocale.en).title, 'Ratio');
    expect(terms.forLocale(AppLocale.fr).title, 'Rapport');
    expect(terms.forLocale(AppLocale.es).title, 'Razón');
    expect(terms.forLocale(AppLocale.es).isReviewed, isTrue);
  });

  test('ES non relu : repli sur l\'anglais', () {
    final json = jsonDecode(ratioJson) as Map<String, Object?>;
    (json['es']! as Map<String, Object?>)['reviewer'] = null;
    final terms = GlossaryTranslations.decode(jsonEncode(json));
    expect(terms.forLocale(AppLocale.es).title, 'Ratio');
  });

  test('ES absent : structure valide, repli sur l\'anglais', () {
    final json = jsonDecode(ratioJson) as Map<String, Object?>..remove('es');
    final terms = GlossaryTranslations.decode(jsonEncode(json));
    expect(terms.entries.keys, unorderedEquals([AppLocale.en, AppLocale.fr]));
    expect(terms.forLocale(AppLocale.es).title, 'Ratio');
  });

  test('EN et FR sont obligatoires (Must)', () {
    final json = jsonDecode(ratioJson) as Map<String, Object?>..remove('fr');
    expect(
      () => GlossaryTranslations.decode(jsonEncode(json)),
      throwsFormatException,
    );
  });

  test('titre ou définition manquant : rejet', () {
    expect(
      () => GlossaryTranslations.decode(
        '{"en": {"title": "Ratio"}, "fr": {"title": "Rapport", "def": "x"}}',
      ),
      throwsFormatException,
    );
  });

  test('encodage / décodage aller-retour', () {
    final terms = GlossaryTranslations.decode(ratioJson);
    final again = GlossaryTranslations.decode(terms.encode());
    expect(
      again.forLocale(AppLocale.fr).definition,
      terms.forLocale(AppLocale.fr).definition,
    );
  });
}
