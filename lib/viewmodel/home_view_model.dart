import 'package:flutter/material.dart';

import '../model/product_get_model.dart';
import '../model/product_filter_model.dart';
import '../services/product_get_services.dart';

class HomeViewModel extends ChangeNotifier {
  final ProductGetServices _service = ProductGetServices();

  List<Products> _allProducts = [];
  List<Products> filteredProducts = [];

  ProductFilter filter = const ProductFilter();
  bool isLoading = true;

  HomeViewModel() {
    loadProducts();
  }

  Future<void> loadProducts() async {
    try {
      final data = await _service.getProducts();
      _allProducts = data.products;
      _applyFilters();
    } catch (e) {
      filteredProducts = [];
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void updateSearch(String value) {
    filter = filter.copyWith(searchQuery: value);
    _applyFilters();
  }

  void updateFilter(ProductFilter newFilter) {
    filter = newFilter;
    _applyFilters();
  }

  void _applyFilters() {
    filteredProducts = _allProducts.where((product) {
      final matchesSearch = product.title
          .toLowerCase()
          .contains(filter.searchQuery.toLowerCase());

      final matchesCategory =
          filter.category == 'All' ||
          product.category == filter.category;

      final matchesPrice =
          product.price >= filter.minPrice &&
          product.price <= filter.maxPrice;

      return matchesSearch && matchesCategory && matchesPrice;
    }).toList();

    notifyListeners();
  }
}
