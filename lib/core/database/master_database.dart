import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import 'database_paths.dart';

part 'master_database.g.dart';

@TableIndex(name: 'idx_profiles_registry_active', columns: {#active})
class ProfilesRegistry extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fullName => text()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get pinHash => text()();
  BoolColumn get biometricEnabled => boolean()();
  BoolColumn get active => boolean()();
  IntColumn get workingDaysPerMonth => integer().withDefault(const Constant(30))();
  IntColumn get standardHours => integer().withDefault(const Constant(8))();
  BoolColumn get fridayPaid => boolean().withDefault(const Constant(false))();
  BoolColumn get overtimeEnabled => boolean().withDefault(const Constant(false))();
  IntColumn get overtimeRatePercent => integer().withDefault(const Constant(150))();
  TextColumn get defaultCurrency => text().withDefault(const Constant('ILS'))();
  DateTimeColumn get joinDate => dateTime().nullable()();
  BoolColumn get paidVacation => boolean().withDefault(const Constant(true))();
  BoolColumn get paidSick => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

@DriftDatabase(tables: [ProfilesRegistry], daos: [ProfilesRegistryDao])
class MasterDatabase extends _$MasterDatabase {
  MasterDatabase() : super(_openMasterConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(profilesRegistry, profilesRegistry.workingDaysPerMonth);
            await m.addColumn(profilesRegistry, profilesRegistry.standardHours);
            await m.addColumn(profilesRegistry, profilesRegistry.fridayPaid);
            await m.addColumn(profilesRegistry, profilesRegistry.overtimeEnabled);
            await m.addColumn(profilesRegistry, profilesRegistry.overtimeRatePercent);
            await m.addColumn(profilesRegistry, profilesRegistry.defaultCurrency);
            await m.addColumn(profilesRegistry, profilesRegistry.joinDate);
            await m.addColumn(profilesRegistry, profilesRegistry.paidVacation);
            await m.addColumn(profilesRegistry, profilesRegistry.paidSick);
          }
        },
      );
}

@DriftAccessor(tables: [ProfilesRegistry])
class ProfilesRegistryDao extends DatabaseAccessor<MasterDatabase>
    with _$ProfilesRegistryDaoMixin {
  ProfilesRegistryDao(super.db);

  Stream<List<ProfilesRegistryData>> watchAllProfiles() {
    return (select(profilesRegistry)
          ..orderBy([
            (t) => OrderingTerm(
                  expression: t.createdAt,
                  mode: OrderingMode.desc,
                ),
          ]))
        .watch();
  }

  Stream<ProfilesRegistryData?> watchActiveProfile() {
    return (select(profilesRegistry)
          ..where((t) => t.active.equals(true)))
        .watchSingleOrNull();
  }

  Future<ProfilesRegistryData?> fetchActiveProfile() {
    return (select(profilesRegistry)..where((t) => t.active.equals(true)))
        .getSingleOrNull();
  }

  Future<ProfilesRegistryData?> fetchProfile(int id) {
    return (select(profilesRegistry)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<int> insertProfile(ProfilesRegistryCompanion entry) {
    return into(profilesRegistry).insert(entry);
  }

  Future<void> updateProfile(ProfilesRegistryData entry) {
    return update(profilesRegistry).replace(entry);
  }

  Future<void> setActiveProfile(int profileId) {
    return transaction(() async {
      await (update(profilesRegistry)..where((t) => t.active.equals(true)))
          .write(const ProfilesRegistryCompanion(active: Value(false)));
      await (update(profilesRegistry)..where((t) => t.id.equals(profileId)))
          .write(const ProfilesRegistryCompanion(active: Value(true)));
    });
  }
}

LazyDatabase _openMasterConnection() {
  return LazyDatabase(() async {
    final path = await DatabasePaths.masterDbPath();
    return NativeDatabase(File(path));
  });
}
