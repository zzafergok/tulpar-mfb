import 'package:tulpar_mfb/core/errors/app_exception.dart';
import 'package:tulpar_mfb/core/errors/failure.dart';
import 'package:tulpar_mfb/core/errors/failure_exception.dart';
import 'package:tulpar_mfb/core/errors/failure_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('mapErrorToFailure', () {
    test('should map FailureException to its failure', () {
      const failure = Failure.server(message: 'Server error');
      const error = FailureException(failure);

      final result = mapErrorToFailure(error);

      expect(result, failure);
    });

    test('should map NetworkException to Failure.network', () {
      const error = NetworkException('No internet');

      final result = mapErrorToFailure(error);

      switch (result) {
        case NetworkFailure(:final message):
          expect(message, 'No internet');
        default:
          fail('Should be network');
      }
    });

    test('should map ServerException to Failure.server', () {
      const error = ServerException('Internal Error', statusCode: 500);

      final result = mapErrorToFailure(error);

      switch (result) {
        case ServerFailure(:final message, :final statusCode):
          expect(message, 'Internal Error');
          expect(statusCode, 500);
        default:
          fail('Should be server');
      }
    });

    test('should map unknown error to Failure.unexpected with toString()', () {
      final error = Exception('Random error');

      final result = mapErrorToFailure(error);

      switch (result) {
        case UnexpectedFailure(:final message):
          expect(message, contains('Random error'));
        default:
          fail('Should be unexpected');
      }
    });
  });
}
