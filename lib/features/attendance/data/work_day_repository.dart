import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';

abstract class WorkDayRepository {
  Stream<List<WorkDay>> watchByDateRange(DateTime start, DateTime end);
  Stream<WorkDay?> watchById(int id);
  Future<WorkDay?> fetchById(int id);
  Future<WorkDay?> fetchByDate(DateTime date);
  Future<int> createWorkDay(WorkDaysCompanion entry);
  Future<void> updateWorkDay(WorkDay entry);

  Stream<List<Shift>> watchShifts(int workDayId);
  Future<int> createShift(ShiftsCompanion entry);
  Future<void> deleteShift(int shiftId);
    Future<void> deleteShiftForWorkDay(int workDayId);

  Future<void> deleteWorkDay(int id);

  Stream<List<Attachment>> watchAttachments(int workDayId);
  Future<int> addAttachment(AttachmentsCompanion entry);
  Future<void> deleteAttachment(int attachmentId);
}

class DriftWorkDayRepository implements WorkDayRepository {
  DriftWorkDayRepository({
    required WorkDaysDao workDaysDao,
    required ShiftsDao shiftsDao,
    required AttachmentsDao attachmentsDao,
  })  : _workDaysDao = workDaysDao,
        _shiftsDao = shiftsDao,
        _attachmentsDao = attachmentsDao;

  final WorkDaysDao _workDaysDao;
  final ShiftsDao _shiftsDao;
  final AttachmentsDao _attachmentsDao;

  @override
  Stream<List<WorkDay>> watchByDateRange(DateTime start, DateTime end) {
    return _workDaysDao.watchByDateRange(start, end);
  }

  @override
  Stream<WorkDay?> watchById(int id) {
    return _workDaysDao.watchById(id);
  }

  @override
  Future<WorkDay?> fetchById(int id) {
    return _workDaysDao.fetchById(id);
  }

  @override
  Future<WorkDay?> fetchByDate(DateTime date) {
    return _workDaysDao.fetchByDate(date);
  }

  @override
  Future<int> createWorkDay(WorkDaysCompanion entry) {
    return _workDaysDao.insertWorkDay(entry);
  }

  @override
  Future<void> updateWorkDay(WorkDay entry) {
    return _workDaysDao.updateWorkDay(entry);
  }

  @override
  Stream<List<Shift>> watchShifts(int workDayId) {
    return _shiftsDao.watchForWorkDay(workDayId);
  }

  @override
  Future<int> createShift(ShiftsCompanion entry) {
    return _shiftsDao.insertShift(entry);
  }

  @override
  Future<void> deleteShift(int shiftId) {
    return _shiftsDao.deleteShift(shiftId);
  }

    @override
    Future<void> deleteShiftForWorkDay(int workDayId) {
      return _shiftsDao.deleteForWorkDay(workDayId);
    }

  @override
  Future<void> deleteWorkDay(int id) {
    return _workDaysDao.deleteWorkDay(id);
  }

  @override
  Stream<List<Attachment>> watchAttachments(int workDayId) {
    return _attachmentsDao.watchForParent(
      AttachmentParentType.workDay,
      workDayId,
    );
  }

  @override
  Future<int> addAttachment(AttachmentsCompanion entry) {
    return _attachmentsDao.insertAttachment(entry);
  }

  @override
  Future<void> deleteAttachment(int attachmentId) {
    return _attachmentsDao.deleteAttachment(attachmentId);
  }
}
