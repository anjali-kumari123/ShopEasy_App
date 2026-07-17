import 'package:flutter/material.dart';

import '../api/api_helper.dart';
import '../model/product_model.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<ProductModel> _allProducts = [];
  List<ProductModel> _filteredProducts = [];

  bool _isLoading = false;

  List<ProductModel> get products => _filteredProducts;

  bool get isLoading => _isLoading;

  /// Load All Products
  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();

    _allProducts = await _apiService.getAllProducts();
    _filteredProducts = _allProducts;

    _isLoading = false;
    notifyListeners();
  }

  /// Load Products By Category
  Future<void> loadProductsByCategory(String category) async {
    _isLoading = true;
    notifyListeners();

    _allProducts = await _apiService.getProductsByCategory(category);
    _filteredProducts = _allProducts;

    _isLoading = false;
    notifyListeners();
  }

  /// Search Product
  void searchProduct(String value) {
    if (value.isEmpty) {
      _filteredProducts = _allProducts;
    } else {
      _filteredProducts = _allProducts.where((product) {
        return product.title.toLowerCase().contains(
          value.toLowerCase(),
        );
      }).toList();
    }

    notifyListeners();
  }
}