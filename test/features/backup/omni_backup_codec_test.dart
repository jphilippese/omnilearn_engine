import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/features/backup/data/omni_backup_codec.dart';

void main() {
  const codec = OmniBackupCodec(iterations: 1000, useIsolate: false);
  final payload = <String, Object?>{
    'format': 'omnilearn-backup',
    'tables': {
      'learner_profiles': [
        {'profile_id': 'p1', 'display_name': 'Prénom-Secret'},
      ],
    },
  };

  test('aller-retour avec le bon PIN', () async {
    final bytes = await codec.encrypt(payload, '4321');
    expect(String.fromCharCodes(bytes.take(4)), 'OMNI');
    expect(await codec.decrypt(bytes, '4321'), payload);
  });

  test('aucune donnée en clair dans le fichier', () async {
    final bytes = await codec.encrypt(payload, '4321');
    expect(latin1.decode(bytes, allowInvalid: true), isNot(contains('Secret')));
    expect(utf8.decode(bytes, allowMalformed: true), isNot(contains('p1')));
  });

  test('sel et nonce aléatoires : deux exports diffèrent', () async {
    final a = await codec.encrypt(payload, '4321');
    final b = await codec.encrypt(payload, '4321');
    expect(a, isNot(equals(b)));
  });

  test('un mauvais PIN est rejeté', () async {
    final bytes = await codec.encrypt(payload, '4321');
    await expectLater(
      codec.decrypt(bytes, '1234'),
      throwsA(isA<OmniBackupAuthException>()),
    );
    await expectLater(
      codec.decrypt(bytes, 'abcd'),
      throwsA(isA<OmniBackupAuthException>()),
    );
  });

  test('toute altération (contenu ou en-tête) est détectée', () async {
    final bytes = await codec.encrypt(payload, '4321');
    for (final index in [bytes.length - 1, bytes.length - 30, 12, 30]) {
      final tampered = Uint8List.fromList(bytes)..[index] ^= 0x01;
      await expectLater(
        codec.decrypt(tampered, '4321'),
        throwsA(isA<OmniBackupAuthException>()),
        reason: 'octet $index',
      );
    }
  });

  test('un fichier étranger est refusé proprement', () async {
    await expectLater(
      codec.decrypt(
          Uint8List.fromList(utf8.encode('SQLite format 3' * 5)), '4321'),
      throwsA(isA<OmniBackupFormatException>()),
    );
    await expectLater(
      codec.decrypt(Uint8List(3), '4321'),
      throwsA(isA<OmniBackupFormatException>()),
    );
  });

  test('itérations hors bornes refusées avant tout calcul', () async {
    final bytes = await codec.encrypt(payload, '4321');
    final tampered = Uint8List.fromList(bytes);
    ByteData.sublistView(tampered, 5, 9).setUint32(0, 0xFFFFFFFF);
    await expectLater(
      codec.decrypt(tampered, '4321'),
      throwsA(isA<OmniBackupFormatException>()),
    );
  });

  test('l\'export exige un PIN valide', () async {
    await expectLater(codec.encrypt(payload, '12'), throwsArgumentError);
  });
}
