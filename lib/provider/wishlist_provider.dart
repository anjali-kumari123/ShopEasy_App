import 'package:flutter/material.dart';

import '../model/product_model.dart';
import '../model/wishlist_model.dart';
import '../shared_preferences/shared_pref_helper.dart';

class WishlistProvider extends ChangeNotifier {
  List<WishlistModel> _wishlist = [];

  List<WishlistModel> get wishlist => _wishlist;
  // Wishlist Count
  int get wishlistCount => _wishlist.length;

  WishlistProvider() {
    loadWishlist();
  }

  void loadWishlist() {
    _wishlist = SharedPrefHelper.getWishlist();
    notifyListeners();
  }

  bool isFavorite(int productId) {
    return _wishlist.any((e) => e.product.id == productId);
  }

  Future<void> toggleWishlist(ProductModel product) async {
    int index = _wishlist.indexWhere(
          (e) => e.product.id == product.id,
    );

    if (index == -1) {
      _wishlist.add(WishlistModel(product: product));
    } else {
      _wishlist.removeAt(index);
    }

    await SharedPrefHelper.saveWishlist(_wishlist);
    notifyListeners();
  }
  Future<void> clearWishlist() async {
    _wishlist.clear();

    await SharedPrefHelper.saveWishlist(_wishlist);

    notifyListeners();
  }

  Future<void> removeWishlist(int index) async {
    _wishlist.removeAt(index);
    await SharedPrefHelper.saveWishlist(_wishlist);
    notifyListeners();
  }

  int get count => _wishlist.length;
}