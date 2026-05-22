import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/features/auth/data/pin_storage.dart';
import 'package:workledger/features/auth/domain/pin_auth_service.dart';
import 'package:workledger/features/auth/domain/pin_hasher.dart';
import 'package:workledger/features/auth/domain/pin_lockout.dart';

class _MemoryPinStorage implements PinStorage {
  String? value;

  @override
  Future<void> clear() async {
    value = null;
  }

  @override
  Future<String?> readHash() async => value;

  @override
  Future<void> writeHash(String hash) async {
    value = hash;
  }
}

void main() {
  test('setPin stores hash and verifyPin succeeds', () async {
    final storage = _MemoryPinStorage();
    final service = PinAuthService(
      storage: storage,
      hasher: PinHasher(),
      lockoutManager: PinLockoutManager(),
    );

    await service.setPin('1234');
    final result = await service.verifyPin('1234');

    expect(result.isSuccess, true);
  });

  test('invalid attempts trigger lockout', () async {
    final storage = _MemoryPinStorage();
    final start = DateTime(2024, 5, 16, 10, 0);
    var now = start;
    final service = PinAuthService(
      storage: storage,
      hasher: PinHasher(),
      lockoutManager: PinLockoutManager(maxAttempts: 3),
      now: () => now,
    );

    await service.setPin('1234');

    await service.verifyPin('0000');
    await service.verifyPin('0000');
    final third = await service.verifyPin('0000');

    expect(third.status, PinCheckStatus.invalid);
    expect(service.lockoutState.isLocked(now), true);

    now = now.add(const Duration(seconds: 10));
    final locked = await service.verifyPin('1234');
    expect(locked.status, PinCheckStatus.locked);
  });

  test('changePin updates hash when current pin is valid', () async {
    final storage = _MemoryPinStorage();
    final service = PinAuthService(
      storage: storage,
      hasher: PinHasher(),
      lockoutManager: PinLockoutManager(),
    );

    await service.setPin('1234');
    final result = await service.changePin(
      currentPin: '1234',
      newPin: '4321',
    );

    expect(result.isSuccess, true);
    expect((await service.verifyPin('4321')).isSuccess, true);
  });
}
