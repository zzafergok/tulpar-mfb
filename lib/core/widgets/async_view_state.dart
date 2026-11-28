import 'package:freezed_annotation/freezed_annotation.dart';

import '../errors/failure.dart';

part 'async_view_state.freezed.dart';

@freezed
sealed class AsyncViewState<T> with _$AsyncViewState<T> {
  const factory AsyncViewState.loading() = AsyncViewStateLoading<T>;
  const factory AsyncViewState.data(T data) = AsyncViewStateData<T>;
  const factory AsyncViewState.empty() = AsyncViewStateEmpty<T>;
  const factory AsyncViewState.error(Failure failure) = AsyncViewStateError<T>;
}

extension AsyncViewStateX<T> on AsyncViewState<T> {
  AsyncViewState<R> mapData<R>(R Function(T data) mapper) {
    return when(
      loading: AsyncViewState<R>.loading,
      data: (data) => AsyncViewState<R>.data(mapper(data)),
      empty: AsyncViewState<R>.empty,
      error: AsyncViewState<R>.error,
    );
  }
}
