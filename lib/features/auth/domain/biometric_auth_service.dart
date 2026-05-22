import 'package:local_auth/local_auth.dart';

enum BiometricAvailability {
  available,
  notSupported,
  notEnrolled,
}

class BiometricAuthService {
  BiometricAuthService({LocalAuthentication? localAuth})
      : _localAuth = localAuth ?? LocalAuthentication();

  final LocalAuthentication _localAuth;

  Future<BiometricAvailability> checkAvailability() async {
    final supported = await _localAuth.isDeviceSupported();
    if (!supported) {
      return BiometricAvailability.notSupported;
    }

    final canCheck = await _localAuth.canCheckBiometrics;
    if (!canCheck) {
      return BiometricAvailability.notEnrolled;
    }

    return BiometricAvailability.available;
  }

  Future<bool> authenticate({required String reason}) async {
    return _localAuth.authenticate(
      localizedReason: reason,
      options: const AuthenticationOptions(
        biometricOnly: true,
        stickyAuth: true,
      ),
    );
  }
}
