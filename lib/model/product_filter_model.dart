class ProductFilter {
  final String searchQuery;
  final String category;
  final double minPrice;
  final double maxPrice;

  const ProductFilter({
    this.searchQuery = '',
    this.category = 'All',
    this.minPrice = 0,
    this.maxPrice = double.infinity,
  });

  ProductFilter copyWith({
    String? searchQuery,
    String? category,
    double? minPrice,
    double? maxPrice,
  }) {
    return ProductFilter(
      searchQuery: searchQuery ?? this.searchQuery,
      category: category ?? this.category,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
    );
  }
}
