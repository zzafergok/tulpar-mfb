import 'package:freezed_annotation/freezed_annotation.dart';

const Object _unset = Object();

/// Sayfalama durumunu temsil eden model.
/// [T] Veri tipi.
@immutable
class PaginatedState<T> {
  const PaginatedState({
    this.items = const [],
    this.isLoading = false,
    this.isFetchingNextPage = false,
    this.hasReachedMax = false,
    this.currentPage = 0,
    this.error,
  });

  final List<T> items;
  final bool isLoading;
  final bool isFetchingNextPage;
  final bool hasReachedMax;
  final int currentPage;
  final Object? error;

  bool get hasError => error != null;

  PaginatedState<T> copyWith({
    List<T>? items,
    bool? isLoading,
    bool? isFetchingNextPage,
    bool? hasReachedMax,
    int? currentPage,
    Object? error = _unset,
  }) {
    return PaginatedState<T>(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      isFetchingNextPage: isFetchingNextPage ?? this.isFetchingNextPage,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
      error: identical(error, _unset) ? this.error : error,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PaginatedState<T> &&
        other.items == items &&
        other.isLoading == isLoading &&
        other.isFetchingNextPage == isFetchingNextPage &&
        other.hasReachedMax == hasReachedMax &&
        other.currentPage == currentPage &&
        other.error == error;
  }

  @override
  int get hashCode {
    return Object.hash(
      items,
      isLoading,
      isFetchingNextPage,
      hasReachedMax,
      currentPage,
      error,
    );
  }
}
