import 'dart:convert';
import 'dart:io' show gzip;
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:pointycastle/export.dart';

import '../../../core/security/pin_hasher.dart';

/// Échec de déchiffrement : PIN incorrect ou fichier altéré (indiscernables
/// par construction, l'authentification GCM couvrant les deux cas).
class OmniBackupAuthException implements Exception {
  const OmniBackupAuthException();

  @override
  String toString() =>
      'OmniBackupAuthException: PIN incorrect ou fichier altéré';
}

/// Fichier qui n'est pas une sauvegarde `.omni` lisible par cette version.
class OmniBackupFormatException implements Exception {
  const OmniBackupFormatException(this.message);

  final String message;

  @override
  String toString() => 'OmniBackupFormatException: $message';
}

/// Conteneur chiffré `.omni` (100 % local, aucun serveur).
///
/// Structure binaire :
/// `"OMNI"` · version (1 o) · itérations PBKDF2 (uint32 BE) · sel (16 o)
/// · nonce (12 o) · AES-256-GCM(gzip(JSON)) avec tag 128 bits.
/// L'en-tête complet est authentifié comme données associées (AAD).
class OmniBackupCodec {
  const OmniBackupCodec(
      {this.iterations = defaultIterations, this.useIsolate = true});

  static const defaultIterations = 200000;
  static const formatVersion = 1;
  static const _magic = [0x4F, 0x4D, 0x4E, 0x49]; // "OMNI"
  static const _saltLength = 16;
  static const _nonceLength = 12;
  static const _headerLength = 4 + 1 + 4 + _saltLength + _nonceLength;
  static const _maxIterations = 5000000;

  final int iterations;
  final bool useIsolate;

  Future<Uint8List> encrypt(Map<String, Object?> payload, String pin) async {
    _checkPin(pin);
    final salt = _randomBytes(_saltLength);
    final nonce = _randomBytes(_nonceLength);
    final header = BytesBuilder()
      ..add(_magic)
      ..addByte(formatVersion)
      ..add(_uint32(iterations))
      ..add(salt)
      ..add(nonce);
    final headerBytes = header.toBytes();
    final plain = gzip.encode(utf8.encode(jsonEncode(payload)));
    final rounds = iterations;

    Uint8List work() {
      final key = pbkdf2(utf8.encode(pin), salt, rounds, 32);
      final cipher =
          _gcm(forEncryption: true, key: key, nonce: nonce, aad: headerBytes);
      return cipher.process(Uint8List.fromList(plain));
    }

    final sealed = await _run(work);
    return Uint8List.fromList([...headerBytes, ...sealed]);
  }

  Future<Map<String, Object?>> decrypt(Uint8List bytes, String pin) async {
    if (bytes.length < _headerLength + 16) {
      throw const OmniBackupFormatException('fichier trop court');
    }
    for (var i = 0; i < _magic.length; i++) {
      if (bytes[i] != _magic[i]) {
        throw const OmniBackupFormatException('signature OMNI absente');
      }
    }
    if (bytes[4] != formatVersion) {
      throw OmniBackupFormatException('version ${bytes[4]} non supportée');
    }
    final iterations = ByteData.sublistView(bytes, 5, 9).getUint32(0);
    if (iterations < 1 || iterations > _maxIterations) {
      throw const OmniBackupFormatException(
          'paramètres de dérivation invalides');
    }
    if (!PinHasher.isValidPin(pin)) throw const OmniBackupAuthException();

    final salt = Uint8List.sublistView(bytes, 9, 9 + _saltLength);
    final nonce = Uint8List.sublistView(bytes, 9 + _saltLength, _headerLength);
    final header = Uint8List.sublistView(bytes, 0, _headerLength);
    final sealed = Uint8List.sublistView(bytes, _headerLength);

    Uint8List? work() {
      final key = pbkdf2(utf8.encode(pin), salt, iterations, 32);
      final cipher =
          _gcm(forEncryption: false, key: key, nonce: nonce, aad: header);
      try {
        return cipher.process(sealed);
      } on InvalidCipherTextException {
        return null;
      }
    }

    final plain = await _run(work);
    if (plain == null) throw const OmniBackupAuthException();
    try {
      final decoded = jsonDecode(utf8.decode(gzip.decode(plain)));
      if (decoded is! Map<String, Object?>) {
        throw const OmniBackupFormatException('contenu JSON inattendu');
      }
      return decoded;
    } on FormatException catch (e) {
      throw OmniBackupFormatException('contenu illisible : ${e.message}');
    }
  }

  Future<T> _run<T>(T Function() work) =>
      useIsolate ? Isolate.run(work) : Future.value(work());

  static void _checkPin(String pin) {
    if (!PinHasher.isValidPin(pin)) {
      throw ArgumentError.value('****', 'pin', 'le PIN doit faire 4 chiffres');
    }
  }

  static GCMBlockCipher _gcm({
    required bool forEncryption,
    required Uint8List key,
    required Uint8List nonce,
    required Uint8List aad,
  }) =>
      GCMBlockCipher(AESEngine())
        ..init(
            forEncryption, AEADParameters(KeyParameter(key), 128, nonce, aad));

  static Uint8List _uint32(int value) =>
      Uint8List(4)..buffer.asByteData().setUint32(0, value);

  static Uint8List _randomBytes(int length) {
    final random = Random.secure();
    return Uint8List.fromList(
      List<int>.generate(length, (_) => random.nextInt(256)),
    );
  }
}
