/// Jenerik sayfalama yanıtı modeli.
class PaginatedResponse<T> {
  const PaginatedResponse({
    required this.items,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
    required this.hasNextPage,
  });

  /// Boş bir başlangıç state'i için yardımcı constructor.
  factory PaginatedResponse.empty() => const PaginatedResponse(
    items: [],
    totalCount: 0,
    currentPage: 0,
    totalPages: 0,
    hasNextPage: false,
  );

  final List<T> items;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  final bool hasNextPage;

  PaginatedResponse<T> copyWith({
    List<T>? items,
    int? totalCount,
    int? currentPage,
    int? totalPages,
    bool? hasNextPage,
  }) {
    return PaginatedResponse<T>(
      items: items ?? this.items,
      totalCount: totalCount ?? this.totalCount,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      hasNextPage: hasNextPage ?? this.hasNextPage,
    );
  }
}
