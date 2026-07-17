import 'package:flutter/material.dart';

import '../api/api_helper.dart';
import '../model/category_model.dart';

class CategoryProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<CategoryModel> _categories = [];

  bool _isLoading = false;
  int _selectedIndex = 0;

  List<CategoryModel> get categories => _categories;

  bool get isLoading => _isLoading;

  int get selectedIndex => _selectedIndex;

  /// Load Categories
  Future<void> loadCategories() async {
    _isLoading = true;
    notifyListeners();

    _categories = await _apiService.getCategories();

    _isLoading = false;
    notifyListeners();
  }

  /// Change Selected Category
  void changeCategory(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}