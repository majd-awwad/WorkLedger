abstract class Failure {
  final String message;

  const Failure(this.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

class StorageFailure extends Failure {
  const StorageFailure(super.message);
}

class SecurityFailure extends Failure {
  const SecurityFailure(super.message);
}

class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}
