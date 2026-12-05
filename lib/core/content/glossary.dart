import 'dart:convert';

import '../database/enums.dart';

/// Traduction d'un terme du glossaire dans une langue.
class GlossaryEntry {
  const GlossaryEntry({
    required this.title,
    required this.definition,
    this.reviewer,
  });

  factory GlossaryEntry.fromJson(Map<String, Object?> json) {
    final title = json['title'];
    final def = json['def'];
    final reviewer = json['reviewer'];
    if (title is! String || title.trim().isEmpty) {
      throw const FormatException('glossaire : "title" manquant');
    }
    if (def is! String || def.trim().isEmpty) {
      throw const FormatException('glossaire : "def" manquant');
    }
    return GlossaryEntry(
      title: title,
      definition: def,
      reviewer: reviewer is String ? reviewer : null,
    );
  }

  final String title;
  final String definition;

  /// Relecteur ayant validé la traduction (null = non relue).
  final String? reviewer;

  bool get isReviewed => reviewer != null && reviewer!.isNotEmpty;

  Map<String, Object?> toJson() => {
        'title': title,
        'def': definition,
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

  /// Entrée pour [locale] ; repli sur l'anglais si absente ou non relue (es).
  GlossaryEntry forLocale(AppLocale locale) {
    final entry = entries[locale];
    if (entry == null) return entries[AppLocale.en]!;
    if (locale == AppLocale.es && !entry.isReviewed) {
      return entries[AppLocale.en]!;
    }
    return entry;
  }

  String encode() => jsonEncode({
        for (final e in entries.entries) e.key.code: e.value.toJson(),
      });
}
