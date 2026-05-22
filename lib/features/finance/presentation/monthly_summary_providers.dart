import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/features/finance/data/monthly_summary_repository.dart';
import 'package:workledger/features/finance/domain/monthly_summary_service.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';
import 'package:workledger/features/reports/data/report_repository.dart';

final monthlySummaryServiceProvider = Provider<MonthlySummaryService?>((ref) {
  final db = ref.watch(activeProfileDatabaseProvider);
  final profile = ref.watch(activeProfileStreamProvider).valueOrNull;
  if (db == null) return null;
  return MonthlySummaryService(
    summaryRepository: DriftMonthlySummaryRepository(db.monthlySummariesDao),
    reportRepository: DriftReportRepository(
      workDaysDao: db.workDaysDao,
      shiftsDao: db.shiftsDao,
      transactionsDao: db.transactionsDao,
    ),
    defaultCurrency: profile?.defaultCurrency,
  );
});
