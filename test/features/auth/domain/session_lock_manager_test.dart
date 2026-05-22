import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/features/auth/domain/session_lock_manager.dart';

void main() {
  test('locks after inactivity timeout', () {
    var now = DateTime(2024, 5, 16, 10, 0);
    final manager = SessionLockManager(
      timeout: const Duration(minutes: 3),
      now: () => now,
    );

    expect(manager.shouldLock(), false);

    now = now.add(const Duration(minutes: 3, seconds: 1));
    expect(manager.shouldLock(), true);
  });

  test('recordActivity resets timeout', () {
    var now = DateTime(2024, 5, 16, 10, 0);
    final manager = SessionLockManager(
      timeout: const Duration(minutes: 3),
      now: () => now,
    );

    now = now.add(const Duration(minutes: 2));
    manager.recordActivity();
    now = now.add(const Duration(minutes: 2));

    expect(manager.shouldLock(), false);
  });
}
