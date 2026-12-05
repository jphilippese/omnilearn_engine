import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/app_database.dart';
import 'package:omnilearn_engine/core/security/pin_hasher.dart';

import '../../helpers/test_database.dart';

String _hex(List<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

void main() {
  group('PBKDF2-HMAC-SHA256 (vecteurs de référence RFC 7914 / 6070)', () {
    test('c = 1', () {
      expect(
        _hex(pbkdf2(utf8.encode('password'), utf8.encode('salt'), 1, 32)),
        '120fb6cffcf8b32c43e7225256c4f837a86548c92ccc35480805987cb70be17b',
      );
    });

    test('c = 4096', () {
      expect(
        _hex(
          pbkdf2(utf8.encode('password'), utf8.encode('salt'), 4096, 32),
        ),
        'c5e478d59288c841aa530db6845c4c8d962893a001ce4e11a4963873aa98134a',
      );
    });
  });

  group('PinHasher', () {
    const hasher = PinHasher(iterations: 1000);

    test('vérifie le bon PIN et rejette un mauvais', () async {
      final encoded = await hasher.hash('2468');
      expect(encoded, startsWith(r'pbkdf2-sha256$1000$'));
      expect(encoded, isNot(contains('2468')));
      expect(await hasher.verify('2468', encoded), isTrue);
      expect(await hasher.verify('2469', encoded), isFalse);
      expect(await hasher.verify('', encoded), isFalse);
    });

    test('sel aléatoire : deux hachages du même PIN diffèrent', () async {
      final a = await hasher.hash('1234');
      final b = await hasher.hash('1234');
      expect(a, isNot(b));
      expect(await hasher.verify('1234', a), isTrue);
      expect(await hasher.verify('1234', b), isTrue);
    });

    test('exige exactement 4 chiffres', () async {
      for (final bad in ['123', '12345', 'abcd', '12 4', '١٢٣٤']) {
        expect(PinHasher.isValidPin(bad), isFalse, reason: bad);
        await expectLater(hasher.hash(bad), throwsArgumentError);
      }
      expect(PinHasher.isValidPin('0000'), isTrue);
    });

    test('un hash mal formé est rejeté sans exception', () async {
      for (final bad in ['', 'abc', r'md5$1$a$b', r'pbkdf2-sha256$x$a$b']) {
        expect(await hasher.verify('1234', bad), isFalse);
      }
    });

    test('le hash est persisté dans parent_settings et revérifiable', () async {
      final db = openTestDatabase();
      addTearDown(db.close);
      await db.into(db.parentSettings).insert(
            ParentSettingsCompanion.insert(
              pinHash: await hasher.hash('9753'),
              parentLocale: AppLocale.fr,
              createdAt: 0,
            ),
          );
      final row = await db.select(db.parentSettings).getSingle();
      expect(row.id, 1);
      expect(await hasher.verify('9753', row.pinHash), isTrue);
    });

    test('comparaison en temps constant', () {
      expect(constantTimeEquals([1, 2, 3], [1, 2, 3]), isTrue);
      expect(constantTimeEquals([1, 2, 3], [1, 2, 4]), isFalse);
      expect(constantTimeEquals([1, 2], [1, 2, 3]), isFalse);
    });
  });
}
