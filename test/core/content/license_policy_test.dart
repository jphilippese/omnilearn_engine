import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/content/license_policy.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';

import '../../helpers/test_database.dart';

void main() {
  group('LicensePolicy', () {
    test('autorise les licences compatibles', () {
      expect(
        LicensePolicy.parse('INTERNAL_ORIGINAL'),
        LicenseType.internalOriginal,
      );
      expect(LicensePolicy.parse('PUBLIC_DOMAIN'), LicenseType.publicDomain);
      expect(LicensePolicy.parse('CC_BY_4_0'), LicenseType.ccBy40);
      expect(LicensePolicy.parse('cc-by-4-0'), LicenseType.ccBy40);
    });

    test('CC_BY_NC est autorisée mais marquée pour filtrage futur', () {
      final license = LicensePolicy.parse('CC_BY_NC');
      expect(license.isNonCommercialOnly, isTrue);
      expect(LicenseType.ccBy40.isNonCommercialOnly, isFalse);
    });

    test('bloque strictement CC_BY_SA et CC_BY_NC_SA', () {
      for (final code in [
        'CC_BY_SA',
        'cc-by-sa',
        'CC_BY_NC_SA',
        ' CC-BY-NC-SA ',
      ]) {
        expect(
          () => LicensePolicy.parse(code),
          throwsA(isA<BlockedLicenseException>()),
          reason: code,
        );
        expect(LicensePolicy.isAllowed(code), isFalse);
      }
    });

    test('bloque les licences inconnues', () {
      expect(LicensePolicy.isAllowed('GPL_3'), isFalse);
      expect(LicensePolicy.isAllowed(''), isFalse);
    });
  });

  group('contrainte CHECK de la table items', () {
    late AppDatabase db;

    setUp(() async {
      db = openTestDatabase();
      await db.into(db.concepts).insert(
            ConceptsCompanion.insert(
              conceptId: 'fractions',
              sequenceOrder: 1,
              gradeBand: 'PRIMARY',
              nameI18nJson: '{}',
            ),
          );
    });
    tearDown(() => db.close());

    Future<void> insertRaw(String license) => db.customStatement(
          'INSERT INTO items (item_id, concept_id, template, item_purpose, '
          'prompt_i18n_json, answer_json, license_type, source_reference) '
          "VALUES ('i_$license', 'fractions', 'FRACTION_MODEL', 'PRACTICE', "
          "'{}', '{}', '$license', 'test')",
        );

    test('rejette CC_BY_SA et CC_BY_NC_SA au niveau SQL', () async {
      await expectLater(insertRaw('CC_BY_SA'), throwsA(isA<Exception>()));
      await expectLater(insertRaw('CC_BY_NC_SA'), throwsA(isA<Exception>()));
    });

    test('accepte les licences autorisées', () async {
      for (final license in LicenseType.values) {
        await insertRaw(license.code);
      }
      final items = await db.select(db.items).get();
      expect(
        items.map((i) => i.licenseType),
        unorderedEquals(LicenseType.values),
      );
      expect(items.every((i) => i.reviewStatus == ReviewStatus.draft), isTrue);
    });
  });
}
