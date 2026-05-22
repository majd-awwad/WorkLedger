import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';

abstract class TransactionRepository {
  Stream<List<Transaction>> watchByDateRange(DateTime start, DateTime end);
  Stream<List<Transaction>> watchByCurrency(String currency);
  Future<Transaction?> fetchById(int id);
  Future<int> createTransaction(TransactionsCompanion entry);
  Future<void> updateTransaction(Transaction entry);

  Stream<List<Attachment>> watchAttachments(int transactionId);
  Future<int> addAttachment(AttachmentsCompanion entry);
  Future<void> deleteAttachment(int attachmentId);
}

class DriftTransactionRepository implements TransactionRepository {
  DriftTransactionRepository({
    required TransactionsDao transactionsDao,
    required AttachmentsDao attachmentsDao,
  })  : _transactionsDao = transactionsDao,
        _attachmentsDao = attachmentsDao;

  final TransactionsDao _transactionsDao;
  final AttachmentsDao _attachmentsDao;

  @override
  Stream<List<Transaction>> watchByDateRange(DateTime start, DateTime end) {
    return _transactionsDao.watchByDateRange(start, end);
  }

  @override
  Stream<List<Transaction>> watchByCurrency(String currency) {
    return _transactionsDao.watchByCurrency(currency);
  }

  @override
  Future<Transaction?> fetchById(int id) {
    return _transactionsDao.fetchById(id);
  }

  @override
  Future<int> createTransaction(TransactionsCompanion entry) {
    return _transactionsDao.insertTransaction(entry);
  }

  @override
  Future<void> updateTransaction(Transaction entry) {
    return _transactionsDao.updateTransaction(entry);
  }

  @override
  Stream<List<Attachment>> watchAttachments(int transactionId) {
    return _attachmentsDao.watchForParent(
      AttachmentParentType.transaction,
      transactionId,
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
