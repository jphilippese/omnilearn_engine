import 'dart:convert';

import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/config/feature_flags.dart';
import 'package:omnilearn_engine/core/content/seed/seed_importer.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/features/assessment/data/assessment_repository.dart';
import 'package:omnilearn_engine/features/session/data/learning_repository.dart';

import '../../core/content/seed_test.dart' show mutate, parseSeed;
import '../../helpers/content_fixtures.dart';
import '../../helpers/test_database.dart';
import 'asvab_foundation_test.dart' show stripAsvab;

/// TA.1b — contenu du module ASVAB : original, en anglais, entièrement en
/// `draft` (seul Philippe signe), et sans effet sur le pilote famille.
void main() {
  final seed = parseSeed();
  final exclusive = [
    for (final c in seed.concepts)
      if (c.exclusiveTrack != null) c,
  ];
  final exclusiveIds = {for (final c in exclusive) c.conceptId};
  final asvabItems = [
    for (final i in seed.items)
      if (exclusiveIds.contains(i.conceptId) ||
          i.itemPurpose == ItemPurpose.mockTest)
        i,
  ];

  group('contenu', () {
    test('19 concepts réservés, tous dans le parcours ASVAB', () {
      expect(exclusive, hasLength(19));
      expect(
        exclusive.map((c) => c.exclusiveTrack).toSet(),
        {LearningTrack.asvab},
      );
      final track = [
        for (final r in seed.trackConcepts)
          if (r.trackId == LearningTrack.asvab) r.conceptId,
      ];
      expect(track, containsAll(exclusiveIds));
      expect(track.toSet(), hasLength(track.length));
    });

    test('parcours AFCT (mode GT) : l\'AR du parcours ASVAB, dans l\'ordre',
        () {
      List<String> track(LearningTrack t) => [
            for (final r in seed.trackConcepts)
              if (r.trackId == t) r.conceptId,
          ];
      final afct = track(LearningTrack.afct);
      final asvab = track(LearningTrack.asvab);
      expect(afct, hasLength(18));
      expect(asvab, containsAll(afct));
      expect(
        [
          for (final c in asvab)
            if (afct.contains(c)) c
        ],
        afct,
      );
      // Problèmes écrits seulement : ni géométrie ni algèbre de MK.
      expect(afct, isNot(contains('pythagorean')));
      expect(afct, isNot(contains('quadratics_basic')));
    });

    test('chaque concept : pré-test, 2 pratiques, post-test, J+7, leçon', () {
      for (final id in exclusiveIds) {
        final purposes = [
          for (final i in seed.items)
            if (i.conceptId == id && i.itemPurpose != ItemPurpose.mockTest)
              i.itemPurpose,
        ];
        expect(
          purposes.where((p) => p == ItemPurpose.practice),
          hasLength(greaterThanOrEqualTo(2)),
          reason: id,
        );
        for (final p in [
          ItemPurpose.preTest,
          ItemPurpose.postTest,
          ItemPurpose.jPlus7,
        ]) {
          expect(purposes, contains(p), reason: '$id $p');
        }
        expect(
          seed.lessons.where((l) => l.conceptId == id),
          hasLength(1),
          reason: id,
        );
      }
    });

    test('original, non relu, jamais présenté comme officiel', () {
      for (final i in asvabItems) {
        expect(i.licenseType, LicenseType.internalOriginal, reason: i.itemId);
        expect(i.reviewStatus, ReviewStatus.draft, reason: i.itemId);
        expect(i.sourceReference, startsWith('asvab-competency:'),
            reason: i.itemId);
        expect(i.promptI18nJson.toLowerCase(), isNot(contains('official')),
            reason: i.itemId);
      }
      for (final l in seed.lessons) {
        if (exclusiveIds.contains(l.conceptId)) {
          expect(l.reviewStatus, ReviewStatus.draft, reason: l.conceptId);
        }
      }
    });

    test('2 tests blancs : formes A et B, 15 AR + 15 MK, 3 distracteurs', () {
      final mocks = [
        for (final i in seed.items)
          if (i.itemPurpose == ItemPurpose.mockTest) i,
      ];
      expect(mocks, hasLength(60));
      final slots = <String>{};
      for (final i in mocks) {
        expect(i.template, ItemTemplate.numericResponse, reason: i.itemId);
        final params = jsonDecode(i.paramsJson) as Map<String, Object?>;
        expect(params['distractors'], hasLength(3), reason: i.itemId);
        final mock = params['mock']! as Map<String, Object?>;
        slots.add('${mock['form']}-${mock['subtest']}-${mock['position']}');
      }
      expect(slots, {
        for (final form in ['A', 'B'])
          for (final sub in ['AR', 'MK'])
            for (var p = 1; p <= 15; p++) '$form-$sub-$p',
      });
    });
  });

  group('application', () {
    late AppDatabase db;
    setUp(() => db = openTestDatabase());
    tearDown(() {
      FeatureFlags.debugAsvabEnabled = null;
      return db.close();
    });

    LearningRepository learning() =>
        LearningRepository(db, DateTime.now, allowDraftContent: true);

    test('pilote famille inchangé par le module', () async {
      await insertProfile(db, ageBand: AgeBand.adult);
      Future<(List<String>, List<String>)> view() async => (
            [
              for (final c in await learning().conceptPath('p1', AgeBand.adult))
                c.conceptId,
            ],
            await AssessmentRepository(db, learning(), DateTime.now)
                .placementItemIds(AgeBand.adult),
          );

      await SeedImporter(db)
          .import(parseSeed(editCurriculum: mutate(stripAsvab)));
      final before = await view();
      await SeedImporter(db).import(seed);
      final after = await view();
      expect(after.$1, before.$1);
      expect(after.$2, before.$2);
      expect(after.$1.toSet().intersection(exclusiveIds), isEmpty);

      // Questions de test blanc : jamais proposées en pratique.
      final playable = await learning().playableItems('ar_multistep');
      expect(playable, isNotEmpty);
      expect(
        playable.where((i) => i.itemPurpose == ItemPurpose.mockTest),
        isEmpty,
      );
    });

    test('profil ASVAB : chemin du parcours, interrupteur requis', () async {
      await insertProfile(db,
          ageBand: AgeBand.high15to18, locale: AppLocale.en);
      await SeedImporter(db).import(seed);
      await (db.update(db.learnerProfiles)).write(
        const LearnerProfilesCompanion(
          learningTrack: Value(LearningTrack.asvab),
        ),
      );
      final order = [
        for (final r in seed.trackConcepts)
          if (r.trackId == LearningTrack.asvab) r.conceptId,
      ];

      // Sans l'interrupteur (APK du pilote) : fil principal.
      expect(await learning().availableDedicatedTracks(), isEmpty);
      final core = await learning().conceptPath('p1', AgeBand.high15to18);
      expect(core.map((c) => c.conceptId).toSet().intersection(exclusiveIds),
          isEmpty);

      FeatureFlags.debugAsvabEnabled = true;
      expect(
        await learning().availableDedicatedTracks(),
        [LearningTrack.asvab, LearningTrack.afct],
      );
      final path = await learning().conceptPath('p1', AgeBand.high15to18);
      expect(path.map((c) => c.conceptId), order);
    });
  });
}
