class PinLockoutState {
  const PinLockoutState({
    this.failedAttempts = 0,
    this.lockoutCount = 0,
    this.lockoutUntil,
  });

  final int failedAttempts;
  final int lockoutCount;
  final DateTime? lockoutUntil;

  bool isLocked(DateTime now) {
    if (lockoutUntil == null) {
      return false;
    }
    return now.isBefore(lockoutUntil!);
  }

  Duration? remainingLockout(DateTime now) {
    if (!isLocked(now)) {
      return null;
    }
    return lockoutUntil!.difference(now);
  }

  PinLockoutState reset() {
    return const PinLockoutState();
  }

  PinLockoutState copyWith({
    int? failedAttempts,
    int? lockoutCount,
    DateTime? lockoutUntil,
  }) {
    return PinLockoutState(
      failedAttempts: failedAttempts ?? this.failedAttempts,
      lockoutCount: lockoutCount ?? this.lockoutCount,
      lockoutUntil: lockoutUntil ?? this.lockoutUntil,
    );
  }
}

class PinLockoutManager {
  PinLockoutManager({
    this.maxAttempts = 5,
    this.baseLockout = const Duration(seconds: 30),
  });

  final int maxAttempts;
  final Duration baseLockout;

  PinLockoutState state = const PinLockoutState();

  PinLockoutState recordSuccess() {
    state = state.reset();
    return state;
  }

  PinLockoutState recordFailure(DateTime now) {
    if (state.isLocked(now)) {
      return state;
    }

    final failed = state.failedAttempts + 1;
    if (failed < maxAttempts) {
      state = state.copyWith(failedAttempts: failed);
      return state;
    }

    final lockoutCount = state.lockoutCount + 1;
    final multiplier = 1 << (lockoutCount - 1);
    final lockoutDuration = Duration(
      seconds: baseLockout.inSeconds * multiplier,
    );
    state = state.copyWith(
      failedAttempts: 0,
      lockoutCount: lockoutCount,
      lockoutUntil: now.add(lockoutDuration),
    );
    return state;
  }
}
