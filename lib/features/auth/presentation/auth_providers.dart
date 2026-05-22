import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/services/secure_storage_keys.dart';
import 'package:workledger/core/services/secure_storage_service.dart';
import 'package:workledger/features/auth/data/pin_storage.dart';
import 'package:workledger/features/auth/domain/biometric_auth_service.dart';
import 'package:workledger/features/auth/domain/pin_auth_service.dart';
import 'package:workledger/features/auth/domain/pin_hasher.dart';
import 'package:workledger/features/auth/domain/pin_lockout.dart';
import 'package:workledger/features/auth/domain/session_lock_manager.dart';

final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService();
});

final masterPinStorageProvider = Provider<PinStorage>((ref) {
  return SecureStoragePinStorage(
    storage: ref.watch(secureStorageServiceProvider),
    key: SecureStorageKeys.masterPinHash,
  );
});

final pinHasherProvider = Provider<PinHasher>((ref) {
  return PinHasher();
});

final pinLockoutManagerProvider = Provider<PinLockoutManager>((ref) {
  return PinLockoutManager();
});

final masterPinAuthProvider = Provider<PinAuthService>((ref) {
  return PinAuthService(
    storage: ref.watch(masterPinStorageProvider),
    hasher: ref.watch(pinHasherProvider),
    lockoutManager: ref.watch(pinLockoutManagerProvider),
  );
});

final biometricAuthProvider = Provider<BiometricAuthService>((ref) {
  return BiometricAuthService();
});

final masterUnlockedProvider = StateProvider<bool>((ref) => false);

final sessionLockManagerProvider = Provider<SessionLockManager>((ref) {
  return SessionLockManager(timeout: const Duration(minutes: 5));
});
