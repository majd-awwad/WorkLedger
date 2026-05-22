import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'master_database.dart';
import 'profile_database.dart';

final masterDatabaseProvider = Provider<MasterDatabase>((ref) {
  final db = MasterDatabase();
  ref.onDispose(db.close);
  return db;
});

final profileDatabaseProvider = Provider.family<ProfileDatabase, int>((ref, profileId) {
  final db = ProfileDatabase(profileId: profileId);
  ref.onDispose(db.close);
  return db;
});
