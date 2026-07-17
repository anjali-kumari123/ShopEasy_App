import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/category_model.dart';
import '../model/product_model.dart';

class ApiService {
  static const String baseUrl = "https://fakestoreapi.com/products";

  //====================== Get Categories ======================

  Future<List<CategoryModel>> getCategories() async {
    final response = await http.get(
      Uri.parse("$baseUrl/categories"),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      return data
          .map((e) => CategoryModel.fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to load categories");
    }
  }

  //====================== Get All Products ======================

  Future<List<ProductModel>> getAllProducts() async {
    final response = await http.get(
      Uri.parse(baseUrl),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      return data
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to load products");
    }
  }

  //====================== Get Products By Category ======================

  Future<List<ProductModel>> getProductsByCategory(
      String category) async {

    final response = await http.get(
      Uri.parse("$baseUrl/category/$category"),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      return data
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to load category products");
    }
  }

  //====================== Get Single Product ======================

  Future<ProductModel> getProductDetail(int id) async {
    final response = await http.get(
      Uri.parse("$baseUrl/$id"),
    );

    if (response.statusCode == 200) {
      return ProductModel.fromJson(
        jsonDecode(response.body),
      );
    } else {
      throw Exception("Product Not Found");
    }
  }
}