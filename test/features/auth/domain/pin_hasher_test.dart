import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/features/auth/domain/pin_hasher.dart';

void main() {
  test('hashPin and verifyPin succeed for correct pin', () async {
    final hasher = PinHasher();
    final hash = await hasher.hashPin('1234');

    expect(await hasher.verifyPin('1234', hash), true);
    expect(await hasher.verifyPin('0000', hash), false);
  });

  test('parse rejects invalid format', () {
    expect(
      () => PinHash.parse('bad-format'),
      throwsFormatException,
    );
  });
}
