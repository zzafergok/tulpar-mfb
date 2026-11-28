import 'package:flutter/material.dart';

import 'async_view_state.dart';

class AsyncViewStateBuilder<T> extends StatelessWidget {
  const AsyncViewStateBuilder({
    required this.state,
    required this.dataBuilder,
    super.key,
    this.loadingBuilder,
    this.emptyBuilder,
    this.errorBuilder,
  });

  final AsyncViewState<T> state;
  final Widget Function(T data) dataBuilder;
  final WidgetBuilder? loadingBuilder;
  final WidgetBuilder? emptyBuilder;
  final Widget Function(BuildContext context, Object error)? errorBuilder;

  @override
  Widget build(BuildContext context) {
    return state.when(
      loading: () =>
          loadingBuilder?.call(context) ??
          const Center(child: CircularProgressIndicator()),
      data: dataBuilder,
      empty: () => emptyBuilder?.call(context) ?? const SizedBox.shrink(),
      error: (failure) =>
          errorBuilder?.call(context, failure) ?? const SizedBox.shrink(),
    );
  }
}
