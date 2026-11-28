import 'app_exception.dart';
import 'failure.dart';
import 'failure_exception.dart';

Failure mapErrorToFailure(Object error) {
  if (error is FailureException) {
    return error.failure;
  }

  if (error is NetworkException) {
    return Failure.network(message: error.message);
  }

  if (error is ServerException) {
    return Failure.server(message: error.message, statusCode: error.statusCode);
  }

  if (error is CacheException) {
    return Failure.cache(message: error.message);
  }

  if (error is ValidationException) {
    return Failure.validation(message: error.message);
  }

  if (error is UnexpectedException) {
    return Failure.unexpected(message: error.message);
  }

  return Failure.unexpected(message: error.toString());
}
