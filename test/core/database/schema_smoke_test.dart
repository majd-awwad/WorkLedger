import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:workledger/core/database/master_database.dart';
import 'package:workledger/core/database/profile_database.dart';

class _FakePathProviderPlatform extends PathProviderPlatform {
  _FakePathProviderPlatform(this.path);

  final String path;

  @override
  Future<String?> getApplicationDocumentsPath() async => path;
}

void main() {
  test('master database creates expected tables', () async {
    final original = PathProviderPlatform.instance;
    final directory = await Directory.systemTemp.createTemp('workledger_master_');
    addTearDown(() async {
      PathProviderPlatform.instance = original;
      await directory.delete(recursive: true);
    });

    PathProviderPlatform.instance = _FakePathProviderPlatform(directory.path);

    final db = MasterDatabase();
    addTearDown(db.close);

    final rows = await db
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'table'")
        .get();
    final names = rows.map((row) => row.read<String>('name')).toSet();

    expect(names.contains('profiles_registry'), true);
  });

  test('profile database creates expected tables', () async {
    final original = PathProviderPlatform.instance;
    final directory = await Directory.systemTemp.createTemp('workledger_profile_');
    addTearDown(() async {
      PathProviderPlatform.instance = original;
      await directory.delete(recursive: true);
    });

    PathProviderPlatform.instance = _FakePathProviderPlatform(directory.path);

    final db = ProfileDatabase(profileId: 42);
    addTearDown(db.close);

    final rows = await db
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'table'")
        .get();
    final names = rows.map((row) => row.read<String>('name')).toSet();

    const expected = [
      'wage_history',
      'work_days',
      'shifts',
      'transactions',
      'attachments',
      'audit_logs',
      'monthly_summaries',
      'app_settings',
    ];

    for (final table in expected) {
      expect(names.contains(table), true);
    }
  });
}
