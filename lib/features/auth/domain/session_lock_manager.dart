typedef SessionNowProvider = DateTime Function();

class SessionLockManager {
  SessionLockManager({
    required Duration timeout,
    SessionNowProvider? now,
  })  : _timeout = timeout,
        _now = now ?? DateTime.now,
        _lastActivity = (now ?? DateTime.now)();

  final Duration _timeout;
  final SessionNowProvider _now;
  DateTime _lastActivity;
  bool _locked = false;

  bool get isLocked => _locked;

  void recordActivity() {
    _lastActivity = _now();
  }

  void lock() {
    _locked = true;
  }

  void unlock() {
    _locked = false;
    _lastActivity = _now();
  }

  bool shouldLock() {
    if (_locked) {
      return true;
    }
    final elapsed = _now().difference(_lastActivity);
    return elapsed >= _timeout;
  }
}
