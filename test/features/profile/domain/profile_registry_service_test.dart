import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/core/database/master_database.dart';
import 'package:workledger/features/profile/data/profile_registry_repository.dart';
import 'package:workledger/features/profile/domain/profile_registry_service.dart';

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

void main() {
  test('createProfile stores UTC timestamps', () async {
    final repo = _FakeProfileRepo();
    final fixedNow = DateTime(2024, 5, 16, 12, 0);
    final service = ProfileRegistryService(
      repository: repo,
      now: () => fixedNow,
    );

    final id = await service.createProfile(
      const ProfileCreateInput(
        fullName: 'Ahmed',
        pinHash: 'hash',
        biometricEnabled: false,
      ),
    );

    final profile = await repo.fetchProfile(id);
    expect(profile, isNotNull);
    expect(profile!.createdAt.isUtc, true);
    expect(profile.updatedAt.isUtc, true);
  });

  test('updateProfile updates name and timestamp', () async {
    final repo = _FakeProfileRepo();
    var now = DateTime(2024, 5, 16, 12, 0);
    final service = ProfileRegistryService(
      repository: repo,
      now: () => now,
    );

    final id = await service.createProfile(
      const ProfileCreateInput(
        fullName: 'Ahmed',
        pinHash: 'hash',
        biometricEnabled: false,
      ),
    );

    now = DateTime(2024, 5, 16, 13, 0);
    final updated = await service.updateProfile(
      ProfileUpdateInput(id: id, fullName: 'Sara'),
    );

    expect(updated.fullName, 'Sara');
    expect(updated.updatedAt.isUtc, true);
  });

  test('createProfile rejects empty name', () async {
    final repo = _FakeProfileRepo();
    final service = ProfileRegistryService(repository: repo);

    expect(
      () => service.createProfile(
        const ProfileCreateInput(
          fullName: ' ',
          pinHash: 'hash',
          biometricEnabled: false,
        ),
      ),
      throwsArgumentError,
    );
  });
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => this.isEmpty ? null : first;
}
