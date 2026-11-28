import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../core/pagination/paginated_controller.dart';
import '../../../../core/pagination/paginated_state.dart';
import '../../../../core/models/paginated_response.dart';
import '../../../../core/widgets/index.dart';

class FoundationPagerDemo extends ConsumerStatefulWidget {
  const FoundationPagerDemo({super.key});

  @override
  ConsumerState<FoundationPagerDemo> createState() =>
      _FoundationPagerDemoState();
}

class _FoundationPagerDemoState extends ConsumerState<FoundationPagerDemo> {
  late final PaginatedController<String, String> _controller;
  PaginatedState<String> _state = const PaginatedState(isLoading: true);

  @override
  void initState() {
    super.initState();
    _controller = PaginatedController<String, String>(
      fetchItems: _mockFetch,
      state: _state,
      onStateUpdate: (newState) => setState(() => _state = newState),
    );
    _controller.init('demo_param');
  }

  Future<PaginatedResponse<String>> _mockFetch(String param, int page) async {
    await Future<void>.delayed(const Duration(seconds: 1));
    if (page > 3) {
      return PaginatedResponse(
        items: [],
        totalCount: 30,
        currentPage: page,
        totalPages: 3,
        hasNextPage: false,
      );
    }
    return PaginatedResponse(
      items: List.generate(
        10,
        (index) => 'Item ${(page - 1) * 10 + index + 1}',
      ),
      totalCount: 30,
      currentPage: page,
      totalPages: 3,
      hasNextPage: page < 3,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(LucideIcons.arrowLeft),
        ),
        title: const Text('Pagination Foundation Demo'),
      ),
      body: _state.isLoading && _state.items.isEmpty
          ? const Center(child: AppLoadingIndicator())
          : ListView.separated(
              padding: const EdgeInsets.only(bottom: 96),
              itemCount: _state.items.length + (!_state.hasReachedMax ? 1 : 0),
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                if (index == _state.items.length) {
                  _controller.fetchNextPage('demo_param');
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: AppLoadingIndicator(size: 20)),
                  );
                }
                return AppListTile(
                  title: Text(_state.items[index]),
                  subtitle: const Text('Paginated Item Description'),
                );
              },
            ),
    );
  }
}
