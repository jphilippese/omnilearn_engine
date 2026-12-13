import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/glossary.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';

import '../../helpers/test_database.dart';

void main() {
  const ratioJson = '''
  {
    "en": {"title": "Ratio", "def": "A comparison of two quantities by division.", "status": "founder_checked", "reviewer": "parent-en"},
    "fr": {"title": "Rapport", "def": "Comparaison de deux grandeurs par division.", "status": "expert_reviewed", "reviewer": "parent-fr"},
    "es": {"title": "Razón", "def": "Comparación de dos cantidades por división.", "status": "founder_checked", "reviewer": "revisor-es"}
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
    expect(terms.forLocale(AppLocale.en)!.title, 'Ratio');
    expect(terms.forLocale(AppLocale.fr)!.title, 'Rapport');
    expect(terms.forLocale(AppLocale.es)!.title, 'Razón');
    expect(terms.forLocale(AppLocale.es)!.isReviewed, isTrue);
    expect(
      terms.entries[AppLocale.fr]!.status,
      ReviewStatus.expertReviewed,
    );
  });

  Map<String, Object?> asDraft(Map<String, Object?> json, String lang) {
    (json[lang]! as Map<String, Object?>)
      ..['status'] = 'draft'
      ..['reviewer'] = null;
    return json;
  }

  test('ES non relu : repli sur l\'anglais, même en développement', () {
    final json = asDraft(jsonDecode(ratioJson) as Map<String, Object?>, 'es');
    final terms = GlossaryTranslations.decode(jsonEncode(json));
    expect(terms.forLocale(AppLocale.es)!.title, 'Ratio');
    expect(terms.forLocale(AppLocale.es, allowDraft: true)!.title, 'Ratio');
  });

  test('release : une traduction draft n\'est jamais servie (TP.1)', () {
    var json = asDraft(jsonDecode(ratioJson) as Map<String, Object?>, 'fr');
    var terms = GlossaryTranslations.decode(jsonEncode(json));
    // FR non relu : repli sur l'anglais relu ; en développement, FR servi.
    expect(terms.forLocale(AppLocale.fr)!.title, 'Ratio');
    expect(terms.forLocale(AppLocale.fr, allowDraft: true)!.title, 'Rapport');
    // Rien de relu : terme masqué en release.
    json = asDraft(json, 'en');
    terms = GlossaryTranslations.decode(jsonEncode(json));
    expect(terms.forLocale(AppLocale.fr), isNull);
    expect(terms.forLocale(AppLocale.en, allowDraft: true)!.title, 'Ratio');
  });

  test('statut relu ⇔ relecteur ; statut inconnu refusé', () {
    for (final entry in [
      '{"title": "T", "def": "D", "status": "founder_checked"}',
      '{"title": "T", "def": "D", "status": "draft", "reviewer": "X"}',
      '{"title": "T", "def": "D", "status": "signed", "reviewer": "X"}',
    ]) {
      expect(
        () => GlossaryTranslations.decode('{"en": $entry, "fr": $entry}'),
        throwsFormatException,
        reason: entry,
      );
    }
  });

  test('ES absent : structure valide, repli sur l\'anglais', () {
    final json = jsonDecode(ratioJson) as Map<String, Object?>..remove('es');
    final terms = GlossaryTranslations.decode(jsonEncode(json));
    expect(terms.entries.keys, unorderedEquals([AppLocale.en, AppLocale.fr]));
    expect(terms.forLocale(AppLocale.es)!.title, 'Ratio');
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
      again.forLocale(AppLocale.fr)!.definition,
      terms.forLocale(AppLocale.fr)!.definition,
    );
  });
}
