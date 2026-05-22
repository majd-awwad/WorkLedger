import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

class PinHash {
  const PinHash({
    required this.iterations,
    required this.saltBase64,
    required this.hashBase64,
  });

  final int iterations;
  final String saltBase64;
  final String hashBase64;

  String encode() {
    return 'pbkdf2_sha256:$iterations:$saltBase64:$hashBase64';
  }

  static PinHash parse(String encoded) {
    final parts = encoded.split(':');
    if (parts.length != 4 || parts.first != 'pbkdf2_sha256') {
      throw const FormatException('Invalid pin hash format');
    }
    final iterations = int.tryParse(parts[1]);
    if (iterations == null || iterations <= 0) {
      throw const FormatException('Invalid iterations');
    }
    return PinHash(
      iterations: iterations,
      saltBase64: parts[2],
      hashBase64: parts[3],
    );
  }
}

class PinHasher {
  PinHasher({
    this.iterations = 100000,
    this.hashBits = 256,
    Random? random,
  }) : _random = random ?? Random.secure();

  final int iterations;
  final int hashBits;
  final Random _random;

  Future<String> hashPin(String pin) async {
    final salt = _randomBytes(16);
    final hashBytes = await _deriveKey(pin, salt, iterations, hashBits);
    return PinHash(
      iterations: iterations,
      saltBase64: base64Encode(salt),
      hashBase64: base64Encode(hashBytes),
    ).encode();
  }

  Future<bool> verifyPin(String pin, String encodedHash) async {
    final parsed = PinHash.parse(encodedHash);
    final salt = base64Decode(parsed.saltBase64);
    final expected = base64Decode(parsed.hashBase64);
    final derived = await _deriveKey(
      pin,
      salt,
      parsed.iterations,
      hashBits,
    );
    return _constantTimeEquals(expected, derived);
  }

  Future<List<int>> _deriveKey(
    String pin,
    List<int> salt,
    int iterations,
    int bits,
  ) async {
    final pbkdf2 = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: iterations,
      bits: bits,
    );
    final secretKey = await pbkdf2.deriveKey(
      secretKey: SecretKey(utf8.encode(pin)),
      nonce: salt,
    );
    return secretKey.extractBytes();
  }

  List<int> _randomBytes(int length) {
    return List<int>.generate(length, (_) => _random.nextInt(256));
  }

  bool _constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) {
      return false;
    }
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }
}
