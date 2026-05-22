import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/features/auth/domain/pin_lockout.dart';

void main() {
  test('lockout triggers after max attempts', () {
    final manager = PinLockoutManager(maxAttempts: 5);
    final now = DateTime(2024, 5, 16, 8, 0);

    for (var i = 0; i < 4; i++) {
      final state = manager.recordFailure(now);
      expect(state.isLocked(now), false);
    }

    final locked = manager.recordFailure(now);
    expect(locked.isLocked(now), true);
    expect(locked.remainingLockout(now)?.inSeconds, 30);
  });

  test('lockout backoff doubles each time', () {
    final manager = PinLockoutManager(maxAttempts: 2);
    final now = DateTime(2024, 5, 16, 9, 0);

    manager.recordFailure(now);
    final first = manager.recordFailure(now);
    expect(first.remainingLockout(now)?.inSeconds, 30);

    final nextTime = now.add(const Duration(seconds: 31));
    manager.recordFailure(nextTime);
    final second = manager.recordFailure(nextTime);
    expect(second.remainingLockout(nextTime)?.inSeconds, 60);
  });
}
