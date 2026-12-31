import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// Salted PBKDF2-HMAC-SHA256 password hasher.
///
/// Passwords are never stored in plain text; only the algorithm parameters,
/// random 128-bit salt, and derived key digest are persisted.
class PasswordHasher {
  PasswordHasher._();

  static const String _algorithm = 'pbkdf2_sha256';
  static const int _iterations = 10000;
  static const int _saltLengthBytes = 16;
  static const int _keyLengthBytes = 32;

  /// Generates a random salt and returns a formatted PBKDF2-SHA256 hash string.
  static String hashPassword(String password) {
    final random = Random.secure();
    final salt = Uint8List.fromList(
      List<int>.generate(_saltLengthBytes, (_) => random.nextInt(256)),
    );
    final derivedKey = _deriveKey(
      password: utf8.encode(password),
      salt: salt,
      iterations: _iterations,
      keyLength: _keyLengthBytes,
    );

    return '$_algorithm\$$_iterations\$'
        '${base64Encode(salt)}\$${base64Encode(derivedKey)}';
  }

  /// Verifies a candidate [password] against an [encodedHash] in constant time.
  static bool verifyPassword(String password, String encodedHash) {
    final parts = encodedHash.split('\$');
    if (parts.length != 4 || parts[0] != _algorithm) return false;

    final iterations = int.tryParse(parts[1]);
    if (iterations == null || iterations <= 0) return false;

    final salt = base64Decode(parts[2]);
    final expectedKey = base64Decode(parts[3]);
    final candidateKey = _deriveKey(
      password: utf8.encode(password),
      salt: salt,
      iterations: iterations,
      keyLength: expectedKey.length,
    );

    return _constantTimeEquals(candidateKey, expectedKey);
  }

  static Uint8List _deriveKey({
    required List<int> password,
    required List<int> salt,
    required int iterations,
    required int keyLength,
  }) {
    final hmac = Hmac(sha256, password);
    final result = BytesBuilder();
    var blockIndex = 1;

    while (result.length < keyLength) {
      final blockInput = Uint8List(salt.length + 4)
        ..setRange(0, salt.length, salt)
        ..[salt.length] = (blockIndex >> 24) & 0xff
        ..[salt.length + 1] = (blockIndex >> 16) & 0xff
        ..[salt.length + 2] = (blockIndex >> 8) & 0xff
        ..[salt.length + 3] = blockIndex & 0xff;

      var u = Uint8List.fromList(hmac.convert(blockInput).bytes);
      final t = Uint8List.fromList(u);

      for (var i = 1; i < iterations; i++) {
        u = Uint8List.fromList(hmac.convert(u).bytes);
        for (var j = 0; j < t.length; j++) {
          t[j] ^= u[j];
        }
      }

      result.add(t);
      blockIndex++;
    }

    return Uint8List.fromList(result.takeBytes().sublist(0, keyLength));
  }

  static bool _constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }
}
