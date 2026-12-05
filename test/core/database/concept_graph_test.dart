import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';

import '../../helpers/test_database.dart';

/// Fil réduit :
///   fractions -> equiv_fractions -> ratios -> proportions -> linear_eq
///                                                \-> unit_conv -> moles
///   (moles dépend aussi de linear_eq)
void main() {
  late AppDatabase db;

  Future<void> addConcept(String id, int order) => db.into(db.concepts).insert(
        ConceptsCompanion.insert(
          conceptId: id,
          sequenceOrder: order,
          gradeBand: 'test',
          nameI18nJson: '{"en":"$id","fr":"$id"}',
        ),
      );

  Future<void> link(String concept, String prerequisite) =>
      db.into(db.conceptDependencies).insert(
            ConceptDependenciesCompanion.insert(
              conceptId: concept,
              prerequisiteConceptId: prerequisite,
            ),
          );

  Future<void> addProfile(String id) => db.into(db.learnerProfiles).insert(
        LearnerProfilesCompanion.insert(
          profileId: id,
          displayName: 'Noé',
          avatarId: 'cat',
          ageBand: AgeBand.middle11to14,
          role: LearnerRole.learner,
          learningLocale: AppLocale.fr,
          decimalSeparator: DecimalSeparator.comma,
          createdAt: 0,
        ),
      );

  Future<void> setMastery(String profile, String concept, double p, double c) =>
      db.into(db.reviewStates).insertOnConflictUpdate(
            ReviewStatesCompanion.insert(
              profileId: profile,
              conceptId: concept,
              proceduralMasteryPct: Value(p),
              conceptualMasteryPct: Value(c),
            ),
          );

  List<String> ids(List<ConceptRow> rows) =>
      rows.map((r) => r.conceptId).toList();

  setUp(() async {
    db = openTestDatabase();
    const order = [
      'fractions',
      'equiv_fractions',
      'ratios',
      'proportions',
      'linear_eq',
      'unit_conv',
      'moles',
    ];
    for (var i = 0; i < order.length; i++) {
      await addConcept(order[i], i + 1);
    }
    await link('equiv_fractions', 'fractions');
    await link('ratios', 'equiv_fractions');
    await link('proportions', 'ratios');
    await link('linear_eq', 'proportions');
    await link('unit_conv', 'proportions');
    await link('moles', 'unit_conv');
    await link('moles', 'linear_eq');
    await addProfile('p1');
  });

  tearDown(() => db.close());

  test('prérequis directs, triés selon le fil', () async {
    expect(
      ids(await db.conceptGraphDao.directPrerequisites('moles')),
      ['linear_eq', 'unit_conv'],
    );
    expect(await db.conceptGraphDao.directPrerequisites('fractions'), isEmpty);
  });

  test('fermeture transitive des prérequis (CTE récursive)', () async {
    expect(
      ids(await db.conceptGraphDao.allPrerequisites('moles')),
      [
        'fractions',
        'equiv_fractions',
        'ratios',
        'proportions',
        'linear_eq',
        'unit_conv',
      ],
    );
  });

  test('un concept sans prérequis est débloqué', () async {
    expect(
      await db.conceptGraphDao.isUnlocked(
        profileId: 'p1',
        conceptId: 'fractions',
      ),
      isTrue,
    );
  });

  test('déblocage selon la maîtrise procédurale ET conceptuelle', () async {
    final dao = db.conceptGraphDao;
    expect(
      ids(await dao.missingPrerequisites(profileId: 'p1', conceptId: 'moles')),
      ['linear_eq', 'unit_conv'],
    );

    await setMastery('p1', 'linear_eq', 90, 85);
    await setMastery('p1', 'unit_conv', 95, 60); // conceptuel insuffisant
    expect(
      ids(await dao.missingPrerequisites(profileId: 'p1', conceptId: 'moles')),
      ['unit_conv'],
    );
    expect(await dao.isUnlocked(profileId: 'p1', conceptId: 'moles'), isFalse);

    await setMastery('p1', 'unit_conv', 95, 80);
    expect(await dao.isUnlocked(profileId: 'p1', conceptId: 'moles'), isTrue);
  });

  test('la maîtrise est propre à chaque profil', () async {
    await addProfile('p2');
    await setMastery('p1', 'fractions', 100, 100);
    expect(
      await db.conceptGraphDao.isUnlocked(
        profileId: 'p2',
        conceptId: 'equiv_fractions',
      ),
      isFalse,
    );
  });

  test('détecte les cycles et refuse l\'auto-dépendance', () async {
    final dao = db.conceptGraphDao;
    expect(
      await dao.wouldCreateCycle(
        conceptId: 'fractions',
        prerequisiteId: 'moles',
      ),
      isTrue,
    );
    expect(
      await dao.wouldCreateCycle(
        conceptId: 'moles',
        prerequisiteId: 'fractions',
      ),
      isFalse,
    );
    await expectLater(link('ratios', 'ratios'), throwsA(isA<Exception>()));
  });

  test('un prérequis inexistant viole la clé étrangère', () async {
    await expectLater(link('ratios', 'inconnu'), throwsA(isA<Exception>()));
  });
}
