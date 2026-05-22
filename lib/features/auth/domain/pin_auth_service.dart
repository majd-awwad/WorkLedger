import 'package:workledger/features/auth/data/pin_storage.dart';
import 'package:workledger/features/auth/domain/pin_hasher.dart';
import 'package:workledger/features/auth/domain/pin_lockout.dart';
import 'package:workledger/features/auth/domain/pin_validator.dart';

enum PinCheckStatus {
  success,
  invalid,
  locked,
  notSet,
}

class PinCheckResult {
  const PinCheckResult({
    required this.status,
    required this.lockoutState,
  });

  final PinCheckStatus status;
  final PinLockoutState lockoutState;

  bool get isSuccess => status == PinCheckStatus.success;
}

typedef NowProvider = DateTime Function();

class PinAuthService {
  PinAuthService({
    required this.storage,
    required this.hasher,
    required this.lockoutManager,
    PinValidator? validator,
    NowProvider? now,
  })  : _validator = validator ?? const PinValidator(),
        _now = now ?? DateTime.now;

  final PinStorage storage;
  final PinHasher hasher;
  final PinLockoutManager lockoutManager;
  final PinValidator _validator;
  final NowProvider _now;

  PinLockoutState get lockoutState => lockoutManager.state;

  Future<bool> isPinSet() async {
    return (await storage.readHash()) != null;
  }

  Future<void> setPin(String pin) async {
    if (!_validator.isValid(pin)) {
      throw ArgumentError.value(pin, 'pin', 'must be 4-6 digits');
    }
    final hash = await hasher.hashPin(pin);
    await storage.writeHash(hash);
  }

  Future<PinCheckResult> verifyPin(String pin) async {
    final now = _now();
    if (lockoutManager.state.isLocked(now)) {
      return PinCheckResult(
        status: PinCheckStatus.locked,
        lockoutState: lockoutManager.state,
      );
    }

    final stored = await storage.readHash();
    if (stored == null) {
      return PinCheckResult(
        status: PinCheckStatus.notSet,
        lockoutState: lockoutManager.state,
      );
    }

    final valid = await hasher.verifyPin(pin, stored);
    if (valid) {
      lockoutManager.recordSuccess();
      return PinCheckResult(
        status: PinCheckStatus.success,
        lockoutState: lockoutManager.state,
      );
    }

    lockoutManager.recordFailure(now);
    return PinCheckResult(
      status: PinCheckStatus.invalid,
      lockoutState: lockoutManager.state,
    );
  }

  Future<PinCheckResult> changePin({
    required String currentPin,
    required String newPin,
  }) async {
    if (!_validator.isValid(newPin)) {
      throw ArgumentError.value(newPin, 'newPin', 'must be 4-6 digits');
    }

    final result = await verifyPin(currentPin);
    if (!result.isSuccess) {
      return result;
    }

    final hash = await hasher.hashPin(newPin);
    await storage.writeHash(hash);
    return result;
  }

  Future<void> clearPin() {
    lockoutManager.recordSuccess();
    return storage.clear();
  }
}
