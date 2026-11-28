import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const Failure._();

  const factory Failure.network({required String message}) = NetworkFailure;

  const factory Failure.server({required String message, int? statusCode}) =
      ServerFailure;

  const factory Failure.cache({required String message}) = CacheFailure;

  const factory Failure.validation({required String message}) =
      ValidationFailure;

  const factory Failure.unexpected({required String message}) =
      UnexpectedFailure;

  String get displayMessage => when(
    network: (message) => message,
    server: (message, _) => message,
    cache: (message) => message,
    validation: (message) => message,
    unexpected: (message) => message,
  );
}
