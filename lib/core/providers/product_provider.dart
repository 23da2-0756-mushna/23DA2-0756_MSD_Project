import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  ProductProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  List<Product> _products = [];
  List<String> _categories = const ['All'];
  int _selectedCategoryIndex = 0;
  String _searchQuery = '';
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _products;
  List<String> get categories => _categories;
  int get selectedCategoryIndex => _selectedCategoryIndex;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final categoriesPayload = await _apiService.getCategories();
      final productsPayload = await _apiService.getProducts(
        category: selectedCategory,
        query: _searchQuery.trim().isEmpty ? null : _searchQuery.trim(),
      );

      _categories = categoriesPayload.map((item) => item.toString()).toList();
      _products = productsPayload
          .map((item) => Product.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList();
    } catch (error) {
      _error = error.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  String? get selectedCategory {
    if (_selectedCategoryIndex <= 0 || _selectedCategoryIndex >= _categories.length) {
      return null;
    }

    return _categories[_selectedCategoryIndex];
  }

  Future<void> selectCategory(int index) async {
    _selectedCategoryIndex = index;
    notifyListeners();
    await loadProducts();
  }

  Future<void> updateSearchQuery(String query) async {
    _searchQuery = query;
    await loadProducts();
  }
}
