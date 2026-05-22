import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/database/database_providers.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/features/profile/data/profile_registry_repository.dart';
import 'package:workledger/features/profile/domain/profile_registry_service.dart';

final profileRegistryRepositoryProvider = Provider<ProfileRegistryRepository>((ref) {
  final db = ref.watch(masterDatabaseProvider);
  return DriftProfileRegistryRepository(db.profilesRegistryDao);
});

final profileRegistryServiceProvider = Provider<ProfileRegistryService>((ref) {
  return ProfileRegistryService(
    repository: ref.watch(profileRegistryRepositoryProvider),
  );
});

final profilesStreamProvider = StreamProvider((ref) {
  return ref.watch(profileRegistryServiceProvider).watchAllProfiles();
});

final activeProfileStreamProvider = StreamProvider((ref) {
  return ref.watch(profileRegistryServiceProvider).watchActiveProfile();
});

final activeProfileDatabaseProvider = Provider<ProfileDatabase?>((ref) {
  final active = ref.watch(activeProfileStreamProvider).valueOrNull;
  if (active == null) {
    return null;
  }
  return ref.watch(profileDatabaseProvider(active.id));
});
