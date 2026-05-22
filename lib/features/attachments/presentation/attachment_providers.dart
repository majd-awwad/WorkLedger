import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/database/transaction_runner.dart';
import 'package:workledger/features/attendance/data/work_day_repository.dart';
import 'package:workledger/features/attendance/domain/work_day_attachment_service.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';

final workDayAttachmentServiceProvider = Provider<WorkDayAttachmentService?>((ref) {
  final db = ref.watch(activeProfileDatabaseProvider);
  final profile = ref.watch(activeProfileStreamProvider).valueOrNull;
  if (db == null || profile == null) return null;
  return WorkDayAttachmentService(
    repository: DriftWorkDayRepository(
      workDaysDao: db.workDaysDao,
      shiftsDao: db.shiftsDao,
      attachmentsDao: db.attachmentsDao,
    ),
    transactionRunner: TransactionRunner(db),
    profileId: profile.id,
  );
});
