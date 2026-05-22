import 'package:drift/drift.dart';
import 'package:workledger/core/database/master_database.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/profile/data/profile_registry_repository.dart';

typedef ProfileNowProvider = DateTime Function();

class ProfileCreateInput {
  const ProfileCreateInput({
    required this.fullName,
    required this.pinHash,
    required this.biometricEnabled,
    this.photoPath,
    this.active = false,
    this.joinDate,
    this.defaultCurrency = 'ILS',
    this.workingDaysPerMonth = 30,
    this.standardHours = 8,
    this.fridayPaid = false,
    this.overtimeEnabled = false,
    this.overtimeRatePercent = 150,
    this.paidVacation = true,
    this.paidSick = true,
  });

  final String fullName;
  final String pinHash;
  final bool biometricEnabled;
  final String? photoPath;
  final bool active;
  final DateTime? joinDate;
  final String defaultCurrency;
  final int workingDaysPerMonth;
  final int standardHours;
  final bool fridayPaid;
  final bool overtimeEnabled;
  final int overtimeRatePercent;
  final bool paidVacation;
  final bool paidSick;
}

class ProfileUpdateInput {
  const ProfileUpdateInput({
    required this.id,
    this.fullName,
    this.photoPath,
    this.pinHash,
    this.biometricEnabled,
    this.active,
  });

  final int id;
  final String? fullName;
  final String? photoPath;
  final String? pinHash;
  final bool? biometricEnabled;
  final bool? active;
}

class ProfileRegistryService {
  ProfileRegistryService({
    required ProfileRegistryRepository repository,
    ProfileNowProvider? now,
  })  : _repository = repository,
        _now = now ?? DateTime.now;

  final ProfileRegistryRepository _repository;
  final ProfileNowProvider _now;

  Stream<List<ProfilesRegistryData>> watchAllProfiles() {
    return _repository.watchAllProfiles();
  }

  Stream<ProfilesRegistryData?> watchActiveProfile() {
    return _repository.watchActiveProfile();
  }

  Future<ProfilesRegistryData?> fetchProfile(int id) {
    return _repository.fetchProfile(id);
  }

  Future<int> createProfile(ProfileCreateInput input) async {
    _validateName(input.fullName);
    final timestamp = TimeHelpers.toUtc(_now());

    final companion = ProfilesRegistryCompanion.insert(
      fullName: input.fullName,
      pinHash: input.pinHash,
      biometricEnabled: input.biometricEnabled,
      active: input.active,
      createdAt: timestamp,
      updatedAt: timestamp,
      photoPath: input.photoPath == null
          ? const Value.absent()
          : Value(input.photoPath),
      joinDate: input.joinDate == null
          ? const Value.absent()
          : Value(input.joinDate),
      defaultCurrency: Value(input.defaultCurrency),
      workingDaysPerMonth: Value(input.workingDaysPerMonth),
      standardHours: Value(input.standardHours),
      fridayPaid: Value(input.fridayPaid),
      overtimeEnabled: Value(input.overtimeEnabled),
      overtimeRatePercent: Value(input.overtimeRatePercent),
      paidVacation: Value(input.paidVacation),
      paidSick: Value(input.paidSick),
    );

    return _repository.createProfile(companion);
  }

  Future<ProfilesRegistryData> updateProfile(ProfileUpdateInput input) async {
    final current = await _repository.fetchProfile(input.id);
    if (current == null) {
      throw StateError('Profile not found');
    }

    final updated = current.copyWith(
      fullName: input.fullName ?? current.fullName,
      photoPath: input.photoPath == null
          ? const Value.absent()
          : Value(input.photoPath),
      pinHash: input.pinHash ?? current.pinHash,
      biometricEnabled: input.biometricEnabled ?? current.biometricEnabled,
      active: input.active ?? current.active,
      updatedAt: TimeHelpers.toUtc(_now()),
    );

    await _repository.updateProfile(updated);
    return updated;
  }

  Future<void> setActiveProfile(int profileId) {
    return _repository.setActiveProfile(profileId);
  }

  Future<void> deleteProfile(int id) async {
    _repository.deleteProfile(id);
  }
}

void _validateName(String name) {
  if (name.trim().isEmpty) {
    throw ArgumentError.value(name, 'fullName', 'must not be empty');
  }
}
