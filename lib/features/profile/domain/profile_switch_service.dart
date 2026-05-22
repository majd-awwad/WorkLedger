import 'package:workledger/core/database/master_database.dart';
import 'package:workledger/features/auth/domain/pin_auth_service.dart';
import 'package:workledger/features/profile/domain/profile_registry_service.dart';

class ProfileSwitchService {
  ProfileSwitchService({
    required PinAuthService masterPinAuth,
    required ProfileRegistryService profiles,
  })  : _masterPinAuth = masterPinAuth,
        _profiles = profiles;

  final PinAuthService _masterPinAuth;
  final ProfileRegistryService _profiles;

  Stream<List<ProfilesRegistryData>> watchProfiles() {
    return _profiles.watchAllProfiles();
  }

  Stream<ProfilesRegistryData?> watchActiveProfile() {
    return _profiles.watchActiveProfile();
  }

  Future<bool> isMasterPinSet() {
    return _masterPinAuth.isPinSet();
  }

  Future<PinCheckResult> verifyMasterPin(String pin) {
    return _masterPinAuth.verifyPin(pin);
  }

  Future<PinCheckResult> authenticateAndSwitch({
    required String pin,
    required int profileId,
  }) async {
    final result = await _masterPinAuth.verifyPin(pin);
    if (result.isSuccess) {
      await _profiles.setActiveProfile(profileId);
    }
    return result;
  }
}
