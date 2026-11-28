import '../models/paginated_response.dart';
import 'paginated_state.dart';

/// Sonsuz kaydırma (Infinite Scroll) mantığını yöneten kontrolcü.
///
/// Riverpod Notifier'lar içinde komposizyon (composition) yöntemiyle kullanılmak üzere tasarlandı.
/// Bu yaklaşım, Riverpod versiyon geçişlerinde (2.x -> 3.x) kalıtım (inheritance) kaynaklı hataları önler.
class PaginatedController<T, P> {
  PaginatedController({
    required Future<PaginatedResponse<T>> Function(P param, int page)
    fetchItems,
    required PaginatedState<T> state,
    required void Function(PaginatedState<T>) onStateUpdate,
  }) : _fetchItems = fetchItems,
       _state = state,
       _onStateUpdate = onStateUpdate;

  final Future<PaginatedResponse<T>> Function(P param, int page) _fetchItems;
  final void Function(PaginatedState<T>) _onStateUpdate;
  PaginatedState<T> _state;

  /// İlk yükleme veya filtre değişimi durumunda kullanılır.
  Future<void> init(P param) async {
    _updateState(_state.copyWith(isLoading: true, error: null));
    try {
      final response = await _fetchItems(param, 1);
      _updateState(
        _state.copyWith(
          isLoading: false,
          items: response.items,
          currentPage: response.currentPage,
          hasReachedMax: !response.hasNextPage,
          error: null,
        ),
      );
    } catch (e) {
      _updateState(_state.copyWith(isLoading: false, error: e));
    }
  }

  /// Liste sonuna gelindiğinde sıradaki sayfayı yükler.
  Future<void> fetchNextPage(P param) async {
    if (_state.isFetchingNextPage || _state.hasReachedMax || _state.isLoading) {
      return;
    }

    _updateState(_state.copyWith(isFetchingNextPage: true));
    try {
      final nextPage = _state.currentPage + 1;
      final response = await _fetchItems(param, nextPage);

      _updateState(
        _state.copyWith(
          isFetchingNextPage: false,
          items: [..._state.items, ...response.items],
          currentPage: response.currentPage,
          hasReachedMax: !response.hasNextPage,
          error: null,
        ),
      );
    } catch (e) {
      _updateState(_state.copyWith(isFetchingNextPage: false, error: e));
    }
  }

  void _updateState(PaginatedState<T> newState) {
    _state = newState;
    _onStateUpdate(newState);
  }
}
