import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/core/database/master_database.dart';
import 'package:workledger/features/auth/data/pin_storage.dart';
import 'package:workledger/features/auth/domain/pin_auth_service.dart';
import 'package:workledger/features/auth/domain/pin_hasher.dart';
import 'package:workledger/features/auth/domain/pin_lockout.dart';
import 'package:workledger/features/profile/data/profile_registry_repository.dart';
import 'package:workledger/features/profile/domain/profile_registry_service.dart';
import 'package:workledger/features/profile/domain/profile_switch_service.dart';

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

class _FakeProfileRepo implements ProfileRegistryRepository {
  final List<ProfilesRegistryData> _data = [];
  int _nextId = 1;

  @override
  Stream<List<ProfilesRegistryData>> watchAllProfiles() async* {
    yield List<ProfilesRegistryData>.from(_data);
  }

  @override
  Stream<ProfilesRegistryData?> watchActiveProfile() async* {
    yield _data.where((profile) => profile.active).firstOrNull;
  }

  @override
  Future<ProfilesRegistryData?> fetchProfile(int id) async {
    return _data.where((profile) => profile.id == id).firstOrNull;
  }

  @override
  Future<int> createProfile(ProfilesRegistryCompanion entry) async {
    final id = _nextId++;
    final profile = ProfilesRegistryData(
      id: id,
      fullName: entry.fullName.value,
      photoPath: entry.photoPath.present ? entry.photoPath.value : null,
      pinHash: entry.pinHash.value,
      biometricEnabled: entry.biometricEnabled.value,
      active: entry.active.value,
      workingDaysPerMonth: entry.workingDaysPerMonth.value,
      standardHours: entry.standardHours.value,
      fridayPaid: entry.fridayPaid.value,
      overtimeEnabled: entry.overtimeEnabled.value,
      overtimeRatePercent: entry.overtimeRatePercent.value,
      defaultCurrency: entry.defaultCurrency.value,
      joinDate: entry.joinDate.present ? entry.joinDate.value : null,
      paidVacation: entry.paidVacation.value,
      paidSick: entry.paidSick.value,
      createdAt: entry.createdAt.value,
      updatedAt: entry.updatedAt.value,
    );
    _data.add(profile);
    return id;
  }

  @override
  Future<void> updateProfile(ProfilesRegistryData entry) async {
    final index = _data.indexWhere((profile) => profile.id == entry.id);
    if (index == -1) {
      throw StateError('Profile not found');
    }
    _data[index] = entry;
  }

  @override
  Future<void> setActiveProfile(int profileId) async {
    for (var i = 0; i < _data.length; i++) {
      final profile = _data[i];
      _data[i] = profile.copyWith(active: profile.id == profileId);
    }
  }

  @override
  Future<void> deleteProfile(int id) async {
    _data.removeWhere((profile) => profile.id == id);
  }
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => this.isEmpty ? null : first;
}

void main() {
  test('authenticateAndSwitch activates profile on success', () async {
    final repo = _FakeProfileRepo();
    final profiles = ProfileRegistryService(repository: repo);

    final id1 = await profiles.createProfile(
      const ProfileCreateInput(
        fullName: 'Ahmed',
        pinHash: 'hash1',
        biometricEnabled: false,
        active: true,
      ),
    );

    final id2 = await profiles.createProfile(
      const ProfileCreateInput(
        fullName: 'Sara',
        pinHash: 'hash2',
        biometricEnabled: false,
      ),
    );

    final storage = _MemoryPinStorage();
    final masterPin = PinAuthService(
      storage: storage,
      hasher: PinHasher(),
      lockoutManager: PinLockoutManager(),
    );
    await masterPin.setPin('1234');

    final switcher = ProfileSwitchService(
      masterPinAuth: masterPin,
      profiles: profiles,
    );

    final result = await switcher.authenticateAndSwitch(
      pin: '1234',
      profileId: id2,
    );

    expect(result.isSuccess, true);
    expect((await repo.fetchProfile(id1))!.active, false);
    expect((await repo.fetchProfile(id2))!.active, true);
  });

  test('authenticateAndSwitch does not change on invalid pin', () async {
    final repo = _FakeProfileRepo();
    final profiles = ProfileRegistryService(repository: repo);

    final id1 = await profiles.createProfile(
      const ProfileCreateInput(
        fullName: 'Ahmed',
        pinHash: 'hash1',
        biometricEnabled: false,
        active: true,
      ),
    );

    final id2 = await profiles.createProfile(
      const ProfileCreateInput(
        fullName: 'Sara',
        pinHash: 'hash2',
        biometricEnabled: false,
      ),
    );

    final storage = _MemoryPinStorage();
    final masterPin = PinAuthService(
      storage: storage,
      hasher: PinHasher(),
      lockoutManager: PinLockoutManager(),
    );
    await masterPin.setPin('1234');

    final switcher = ProfileSwitchService(
      masterPinAuth: masterPin,
      profiles: profiles,
    );

    final result = await switcher.authenticateAndSwitch(
      pin: '0000',
      profileId: id2,
    );

    expect(result.isSuccess, false);
    expect((await repo.fetchProfile(id1))!.active, true);
    expect((await repo.fetchProfile(id2))!.active, false);
  });

  test('isMasterPinSet reflects storage state', () async {
    final storage = _MemoryPinStorage();
    final masterPin = PinAuthService(
      storage: storage,
      hasher: PinHasher(),
      lockoutManager: PinLockoutManager(),
    );

    final switcher = ProfileSwitchService(
      masterPinAuth: masterPin,
      profiles: ProfileRegistryService(repository: _FakeProfileRepo()),
    );

    expect(await switcher.isMasterPinSet(), false);
    await masterPin.setPin('1234');
    expect(await switcher.isMasterPinSet(), true);
  });
}
