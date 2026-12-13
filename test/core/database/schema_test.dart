import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';

import '../../helpers/test_database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = openTestDatabase());
  tearDown(() => db.close());

  test(
      'crée les 17 tables du schéma (V0 + Club Famille + Classe + parcours '
      'dédiés + retours du pilote), sans synchronisation', () async {
    final rows = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'table' "
          "AND name NOT LIKE 'sqlite_%' ORDER BY name",
        )
        .get();
    final names = rows.map((r) => r.read<String>('name')).toList();
    expect(
      names,
      unorderedEquals([
        'parent_settings',
        'learner_profiles',
        'concepts',
        'concept_dependencies',
        'items',
        'item_steps',
        'misconceptions',
        'glossary_terms',
        'review_states',
        'attempt_events',
        'active_session_snapshots',
        'kudos',
        'app_settings',
        'class_progress_imports',
        'track_concepts',
        'practice_test_runs',
        'content_feedback',
      ]),
    );
    expect(names, isNot(contains('sync_outbox')));
  });

  test('les clés étrangères sont actives', () async {
    final row = await db.customSelect('PRAGMA foreign_keys').getSingle();
    expect(row.data.values.first, 1);
  });

  test('parent_settings n\'accepte qu\'une seule ligne (id = 1)', () async {
    await expectLater(
      db.into(db.parentSettings).insert(
            ParentSettingsCompanion.insert(
              id: const Value(2),
              pinHash: 'x',
              parentLocale: AppLocale.fr,
              createdAt: 0,
            ),
          ),
      throwsA(isA<Exception>()),
    );
  });

  test('un profil Éveil ne peut dépasser 10 minutes par jour', () async {
    Future<void> insert(LearnerRole role, int minutes) =>
        db.into(db.learnerProfiles).insert(
              LearnerProfilesCompanion.insert(
                profileId: 'p-${role.code}-$minutes',
                displayName: 'Léa',
                avatarId: 'fox',
                ageBand: AgeBand.early3to5,
                role: role,
                learningLocale: AppLocale.fr,
                decimalSeparator: DecimalSeparator.comma,
                dailyLimitMinutes: Value(minutes),
                createdAt: 0,
              ),
            );

    await insert(LearnerRole.early, 10);
    await expectLater(insert(LearnerRole.early, 15), throwsA(isA<Exception>()));
    await insert(LearnerRole.learner, 15);
  });

  test('les codes d\'énumération sont persistés tels que documentés', () async {
    await db.into(db.learnerProfiles).insert(
          LearnerProfilesCompanion.insert(
            profileId: 'p1',
            displayName: 'Sam',
            avatarId: 'owl',
            ageBand: AgeBand.middle11to14,
            role: LearnerRole.learner,
            learningLocale: AppLocale.en,
            decimalSeparator: DecimalSeparator.dot,
            createdAt: 0,
          ),
        );
    final raw = await db
        .customSelect('SELECT age_band, role, learning_locale, '
            'decimal_separator, daily_limit_minutes FROM learner_profiles')
        .getSingle();
    expect(raw.data, {
      'age_band': 'MIDDLE_11_14',
      'role': 'LEARNER',
      'learning_locale': 'en',
      'decimal_separator': '.',
      'daily_limit_minutes': 15,
    });
  });
}
