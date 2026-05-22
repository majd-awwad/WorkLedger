import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/features/attendance/data/work_day_repository.dart';
import 'package:workledger/features/attendance/domain/work_day_service.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';

final quickAddActiveProfileProvider = activeProfileStreamProvider;

final quickAddProfileDatabaseProvider = activeProfileDatabaseProvider;

final quickAddWorkDayServiceProvider = Provider<WorkDayService?>((ref) {
  final db = ref.watch(quickAddProfileDatabaseProvider);
  if (db == null) {
    return null;
  }

  final repository = DriftWorkDayRepository(
    workDaysDao: db.workDaysDao,
    shiftsDao: db.shiftsDao,
    attachmentsDao: db.attachmentsDao,
  );

  return WorkDayService(
    repository: repository,
    transactionRunner: TransactionRunner(db),
  );
});

final quickAttendanceControllerProvider =
    AsyncNotifierProvider<QuickAttendanceController, void>(
  QuickAttendanceController.new,
);

enum QuickAddResult {
  created,
  alreadyExists,
}

class QuickAttendanceController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<QuickAddResult> addAttendance(AttendanceType type) async {
    state = const AsyncLoading();
    try {
      final service = ref.read(quickAddWorkDayServiceProvider);
      if (service == null) {
        throw StateError('No active profile');
      }

      final result = await service.ensureWorkDay(
        date: DateTime.now(),
        attendanceType: type,
      );

      state = const AsyncData(null);
      return result.created
          ? QuickAddResult.created
          : QuickAddResult.alreadyExists;
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }
}
