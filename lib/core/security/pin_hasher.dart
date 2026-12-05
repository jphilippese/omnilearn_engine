import 'dart:convert';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// Hachage du code PIN parent (4 chiffres) : PBKDF2-HMAC-SHA256 salé.
///
/// Format stocké : `pbkdf2-sha256$<itérations>$<sel base64>$<hash base64>`.
class PinHasher {
  const PinHasher({
    this.iterations = defaultIterations,
    this.saltLength = 16,
    this.useIsolate = true,
  });

  static const defaultIterations = 120000;
  static const _scheme = 'pbkdf2-sha256';
  static final _pinPattern = RegExp(r'^\d{4}$');

  final int iterations;
  final int saltLength;

  /// Calcul hors isolat principal (désactivable pour les tests de widgets).
  final bool useIsolate;

  Future<T> _run<T>(T Function() computation) =>
      useIsolate ? Isolate.run(computation) : Future.value(computation());

  static bool isValidPin(String pin) => _pinPattern.hasMatch(pin);

  /// Calcule le hash encodé d'un PIN valide (hors isolat principal).
  Future<String> hash(String pin) async {
    _ensureValid(pin);
    final salt = _randomBytes(saltLength);
    final iterations = this.iterations;
    return _run(() => encode(pin, salt, iterations));
  }

  /// Vérifie [pin] contre [encodedHash] en temps constant.
  Future<bool> verify(String pin, String encodedHash) async {
    if (!isValidPin(pin)) return false;
    final parsed = _Parsed.tryParse(encodedHash);
    if (parsed == null) return false;
    final candidate = await _run(
      () => pbkdf2(utf8.encode(pin), parsed.salt, parsed.iterations, 32),
    );
    return constantTimeEquals(candidate, parsed.hash);
  }

  /// Encodage synchrone (utile aux tests et aux isolats).
  static String encode(String pin, List<int> salt, int iterations) {
    final derived = pbkdf2(utf8.encode(pin), salt, iterations, 32);
    return '$_scheme\$$iterations\$${base64.encode(salt)}'
        '\$${base64.encode(derived)}';
  }

  void _ensureValid(String pin) {
    if (!isValidPin(pin)) {
      throw ArgumentError.value('****', 'pin', 'le PIN doit faire 4 chiffres');
    }
  }
}

/// PBKDF2 (RFC 8018) avec HMAC-SHA256.
Uint8List pbkdf2(
  List<int> password,
  List<int> salt,
  int iterations,
  int keyLength,
) {
  if (iterations < 1) throw ArgumentError.value(iterations, 'iterations');
  final hmac = Hmac(sha256, password);
  final blocks = (keyLength / 32).ceil();
  final out = BytesBuilder(copy: false);
  for (var block = 1; block <= blocks; block++) {
    final blockIndex = Uint8List(4)
      ..buffer.asByteData().setUint32(0, block, Endian.big);
    var u = hmac.convert([...salt, ...blockIndex]).bytes;
    final t = Uint8List.fromList(u);
    for (var i = 1; i < iterations; i++) {
      u = hmac.convert(u).bytes;
      for (var j = 0; j < t.length; j++) {
        t[j] ^= u[j];
      }
    }
    out.add(t);
  }
  return Uint8List.sublistView(out.takeBytes(), 0, keyLength);
}

bool constantTimeEquals(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  var diff = 0;
  for (var i = 0; i < a.length; i++) {
    diff |= a[i] ^ b[i];
  }
  return diff == 0;
}

Uint8List _randomBytes(int length) {
  final random = Random.secure();
  return Uint8List.fromList(
    List<int>.generate(length, (_) => random.nextInt(256)),
  );
}

class _Parsed {
  const _Parsed(this.iterations, this.salt, this.hash);

  final int iterations;
  final List<int> salt;
  final List<int> hash;

  static _Parsed? tryParse(String encoded) {
    final parts = encoded.split(r'$');
    if (parts.length != 4 || parts[0] != PinHasher._scheme) return null;
    final iterations = int.tryParse(parts[1]);
    if (iterations == null || iterations < 1) return null;
    try {
      return _Parsed(
        iterations,
        base64.decode(parts[2]),
        base64.decode(parts[3]),
      );
    } on FormatException {
      return null;
    }
  }
}
