import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../errors/failure.dart';
import '../errors/failure_exception.dart';
import '../widgets/async_view_state.dart';

/// # AsyncValue vs AsyncViewState — Usage Guide
///
/// This project uses TWO patterns for handling async state in the UI.
/// Choose based on your use case:
///
/// ## Option A: Use `AsyncViewStateBuilder` (PREFERRED for screens)
/// Convert Riverpod's `AsyncValue` to `AsyncViewState` using `.toViewState()`.
/// Best for: screens that need distinct loading/empty/error/data UI states.
///
/// ```dart
/// // In a provider:
/// final myViewStateProvider = Provider<AsyncViewState<List<Item>>>((ref) {
///   return ref.watch(myControllerProvider).toViewState();
/// });
///
/// // In a widget:
/// AsyncViewStateBuilder(state: ref.watch(myViewStateProvider), ...)
/// ```
///
/// ## Option B: Use `AsyncValue` directly (for simple cases)
/// Use Riverpod's built-in `.when()` directly on the async notifier.
/// Best for: small widgets that don't need an empty state.
///
/// ## Rule: Never mix both in the same feature.
/// Pick one approach per feature and stay consistent.
extension AsyncValueX<T> on AsyncValue<T> {
  AsyncViewState<T> toViewState({bool treatEmptyListAsEmpty = true}) {
    return when(
      data: (data) {
        if (treatEmptyListAsEmpty && data is List && data.isEmpty) {
          return const AsyncViewState.empty();
        }
        return AsyncViewState.data(data);
      },
      loading: AsyncViewState<T>.loading,
      error: (error, _) {
        final failure = switch (error) {
          FailureException(:final failure) => failure,
          _ => Failure.unexpected(message: error.toString()),
        };
        return AsyncViewState.error(failure);
      },
    );
  }
}
