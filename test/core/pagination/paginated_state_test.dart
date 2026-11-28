import 'package:tulpar_mfb/core/models/paginated_response.dart';
import 'package:tulpar_mfb/core/pagination/paginated_controller.dart';
import 'package:tulpar_mfb/core/pagination/paginated_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('copyWith can clear an existing error with error: null', () {
    final state = PaginatedState<int>(error: Exception('stale'));

    final next = state.copyWith(error: null);

    expect(next.error, isNull);
    expect(next.hasError, false);
  });

  test('controller clears stale error after a successful init', () async {
    var state = PaginatedState<int>(error: Exception('stale'));
    final controller = PaginatedController<int, String>(
      state: state,
      onStateUpdate: (nextState) => state = nextState,
      fetchItems: (_, _) async => const PaginatedResponse<int>(
        items: [1, 2],
        totalCount: 2,
        currentPage: 1,
        totalPages: 1,
        hasNextPage: false,
      ),
    );

    await controller.init('query');

    expect(state.items, [1, 2]);
    expect(state.error, isNull);
  });
}
