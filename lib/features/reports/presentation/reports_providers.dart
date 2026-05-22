import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/features/reports/data/report_repository.dart';
import 'package:workledger/features/reports/domain/report_export_service.dart';
import 'package:workledger/features/reports/domain/report_service.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';

final _reportRepositoryProvider = Provider<ReportRepository?>((ref) {
  final db = ref.watch(activeProfileDatabaseProvider);
  if (db == null) return null;
  return DriftReportRepository(
    workDaysDao: db.workDaysDao,
    shiftsDao: db.shiftsDao,
    transactionsDao: db.transactionsDao,
  );
});

final reportServiceProvider = Provider<ReportService?>((ref) {
  final repo = ref.watch(_reportRepositoryProvider);
  if (repo == null) return null;
  return ReportService(repository: repo);
});

final reportExportServiceProvider = Provider<ReportExportService>((ref) {
  return ReportExportService();
});
