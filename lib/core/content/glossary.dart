import 'dart:convert';

import '../database/enums.dart';

/// Traduction d'un terme du glossaire dans une langue.
class GlossaryEntry {
  const GlossaryEntry({
    required this.title,
    required this.definition,
    this.status = ReviewStatus.draft,
    this.reviewer,
  });

  factory GlossaryEntry.fromJson(Map<String, Object?> json) {
    final title = json['title'];
    final def = json['def'];
    final reviewer = json['reviewer'];
    final status = json['status'] ?? ReviewStatus.draft.code;
    if (title is! String || title.trim().isEmpty) {
      throw const FormatException('glossaire : "title" manquant');
    }
    if (def is! String || def.trim().isEmpty) {
      throw const FormatException('glossaire : "def" manquant');
    }
    if (status is! String) {
      throw const FormatException('glossaire : "status" invalide');
    }
    final entry = GlossaryEntry(
      title: title,
      definition: def,
      status: ReviewStatus.values.firstWhere(
        (s) => s.code == status,
        orElse: () =>
            throw FormatException('glossaire : statut inconnu "$status"'),
      ),
      reviewer:
          reviewer is String && reviewer.trim().isNotEmpty ? reviewer : null,
    );
    if (entry.status.isChecked != (entry.reviewer != null)) {
      throw const FormatException(
        'glossaire : un statut relu exige un relecteur, et inversement',
      );
    }
    return entry;
  }

  final String title;
  final String definition;

  /// Statut de relecture de cette traduction (schéma 6, TP.1).
  final ReviewStatus status;

  /// Relecteur et date (`"Nom (AAAA-MM-JJ)"`) ; null tant que `draft`.
  final String? reviewer;

  bool get isReviewed => status.isChecked;

  Map<String, Object?> toJson() => {
        'title': title,
        'def': definition,
        'status': status.code,
        'reviewer': reviewer,
      };
}

/// Contenu de `glossary_terms.translations_json`.
///
/// `en` et `fr` sont obligatoires (Must) ; `es` est optionnel (Should) et
/// n'est servi que s'il a été relu.
class GlossaryTranslations {
  GlossaryTranslations(Map<AppLocale, GlossaryEntry> entries)
      : entries = Map.unmodifiable(entries) {
    for (final required in const [AppLocale.en, AppLocale.fr]) {
      if (!entries.containsKey(required)) {
        throw FormatException(
          'glossaire : traduction "${required.code}" requise',
        );
      }
    }
  }

  factory GlossaryTranslations.decode(String jsonText) {
    final decoded = jsonDecode(jsonText);
    if (decoded is! Map<String, Object?>) {
      throw const FormatException('glossaire : objet JSON attendu');
    }
    final entries = <AppLocale, GlossaryEntry>{};
    for (final locale in AppLocale.values) {
      final value = decoded[locale.code];
      if (value == null) continue;
      if (value is! Map<String, Object?>) {
        throw FormatException('glossaire : entrée "${locale.code}" invalide');
      }
      entries[locale] = GlossaryEntry.fromJson(value);
    }
    return GlossaryTranslations(entries);
  }

  final Map<AppLocale, GlossaryEntry> entries;

  /// Entrée pour [locale], avec repli sur l'anglais si elle est absente ou
  /// non relue (l'espagnol n'est jamais servi non relu). Sans
  /// [allowDraft] (release), seules les traductions relues sont servies :
  /// null si ni [locale] ni l'anglais ne le sont.
  GlossaryEntry? forLocale(AppLocale locale, {bool allowDraft = false}) {
    bool servable(GlossaryEntry? e, AppLocale l) =>
        e != null && (e.isReviewed || (allowDraft && l != AppLocale.es));
    final entry = entries[locale];
    if (servable(entry, locale)) return entry;
    final en = entries[AppLocale.en];
    return servable(en, AppLocale.en) ? en : null;
  }

  String encode() => jsonEncode({
        for (final e in entries.entries) e.key.code: e.value.toJson(),
      });
}
