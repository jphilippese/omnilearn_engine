import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/profiles/data/profile_repository.dart';
import 'package:omnilearn_engine/features/profiles/domain/profile_draft.dart';

import '../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late ProfileRepository repo;
  var tick = 0;

  setUp(() {
    db = openTestDatabase();
    repo = ProfileRepository(
      db,
      () => DateTime.fromMillisecondsSinceEpoch(1000 + tick++),
    );
  });
  tearDown(() => db.close());

  ProfileDraft draft(String name, {AgeBand band = AgeBand.primary6to10}) =>
      ProfileDraft.initial(ageBand: band).copyWith(displayName: name);

  test('crée, relit (ordre de création) et met à jour un profil', () async {
    final a = await repo.save(draft('  Léa  '));
    await repo.save(draft('Noé'));
    final all = await repo.getAll();
    expect(all.map((p) => p.displayName), ['Léa', 'Noé']);

    final row = (await repo.findById(a))!;
    await repo.save(
      ProfileRepository.toDraft(row).copyWith(
          displayName: 'Léa B.',
          interests: ['space', 'music']).withLearningLocale(AppLocale.en),
    );
    final updated = (await repo.findById(a))!;
    expect(updated.displayName, 'Léa B.');
    expect(updated.learningLocale, AppLocale.en);
    expect(updated.decimalSeparator, DecimalSeparator.dot);
    expect(ProfileRepository.toDraft(updated).interests, ['space', 'music']);
    expect(updated.createdAt, row.createdAt);
  });

  test('refuse un brouillon invalide', () async {
    await expectLater(
      repo.save(draft('')),
      throwsA(isA<ProfileValidationException>()),
    );
    expect(await repo.getAll(), isEmpty);
  });

  test('la suppression efface la progression et les liens de tutorat',
      () async {
    final child = await repo.save(draft('Noé'));
    final tutor = await repo.save(
      draft('Sarah', band: AgeBand.high15to18)
          .copyWith(role: LearnerRole.tutor, tutoredProfileIds: [child]),
    );
    await db.into(db.concepts).insert(
          ConceptsCompanion.insert(
            conceptId: 'fractions',
            sequenceOrder: 1,
            gradeBand: 'PRIMARY',
            nameI18nJson: '{}',
          ),
        );
    await db.into(db.reviewStates).insert(
          ReviewStatesCompanion.insert(
            profileId: child,
            conceptId: 'fractions',
            proceduralMasteryPct: const Value(50),
          ),
        );

    await repo.delete(child);

    expect(await repo.findById(child), isNull);
    expect(await db.select(db.reviewStates).get(), isEmpty);
    final tutorRow = (await repo.findById(tutor))!;
    expect(
        ProfileRepository.decodeIds(tutorRow.tutoredProfileIdsJson), isEmpty);
  });

  test('un tuteur ne peut pas se tutorer lui-même', () async {
    final id = await repo.save(draft('Sarah', band: AgeBand.high15to18));
    final row = (await repo.findById(id))!;
    await repo.save(
      ProfileRepository.toDraft(row)
          .copyWith(role: LearnerRole.tutor, tutoredProfileIds: [id]),
    );
    final updated = (await repo.findById(id))!;
    expect(ProfileRepository.decodeIds(updated.tutoredProfileIdsJson), isEmpty);
  });
}
