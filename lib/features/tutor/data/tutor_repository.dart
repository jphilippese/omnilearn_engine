import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers.dart';
import '../domain/tutor_guide.dart';

/// Lecture des aides du Mode Tuteur (erreurs types et remédiations).
class TutorRepository {
  TutorRepository(this._db);

  final AppDatabase _db;

  /// Guide d'une erreur type dans [locale] (repli anglais) ; null si
  /// l'identifiant est inconnu du contenu.
  Future<MisconceptionGuide?> misconceptionGuide(
    String misconceptionId,
    AppLocale locale,
  ) async {
    final row = await (_db.select(_db.misconceptions)
          ..where((m) => m.misconceptionId.equals(misconceptionId)))
        .getSingleOrNull();
    if (row == null) return null;
    return MisconceptionGuide(
      id: row.misconceptionId,
      description: _text(row.descriptionI18nJson, locale),
      tutorQuestion: _text(row.tutorQuestionI18nJson, locale),
      hints: _hints(row.learnerHintI18nJson, locale),
    );
  }

  static String _text(String json, AppLocale locale) {
    final decoded = jsonDecode(json);
    if (decoded is! Map) return '';
    final value = decoded[locale.code] ?? decoded[AppLocale.en.code];
    return value is String ? value : '';
  }

  static List<String> _hints(String json, AppLocale locale) {
    final decoded = jsonDecode(json);
    if (decoded is! Map) return const [];
    final value = decoded[locale.code] ?? decoded[AppLocale.en.code];
    return value is List ? value.whereType<String>().toList() : const [];
  }
}

final tutorRepositoryProvider = Provider<TutorRepository>(
  (ref) => TutorRepository(ref.watch(appDatabaseProvider)),
);

final misconceptionGuideProvider =
    FutureProvider.autoDispose.family<MisconceptionGuide?, (String, AppLocale)>(
  (ref, key) =>
      ref.watch(tutorRepositoryProvider).misconceptionGuide(key.$1, key.$2),
);
