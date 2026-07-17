// import '../model/wishlist_model.dart';
//
// List<WishlistModel> wishlistItems = [];



import 'package:flutter/material.dart';
import '../model/wishlist_model.dart';

List<WishlistModel> wishlistItems = [];

ValueNotifier<int> wishlistNotifier = ValueNotifier(0);

int getWishlistCount() {
  return wishlistItems.length;
}

void updateWishlistCount() {
  wishlistNotifier.value = getWishlistCount();
}