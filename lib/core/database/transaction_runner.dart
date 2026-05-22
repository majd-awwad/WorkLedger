import 'package:drift/drift.dart';

typedef TransactionCallback<T> = Future<T> Function();

class TransactionRunner {
  const TransactionRunner(this._db);

  final GeneratedDatabase _db;

  Future<T> run<T>(TransactionCallback<T> action) {
    return _db.transaction(action);
  }
}
