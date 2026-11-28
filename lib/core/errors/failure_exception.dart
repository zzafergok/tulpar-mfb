import 'failure.dart';

class FailureException implements Exception {
  const FailureException(this.failure);

  final Failure failure;
}
