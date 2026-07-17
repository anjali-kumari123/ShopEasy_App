

import 'package:flutter/material.dart';

import '../../model/cart_model.dart';


List<CartModel> cartItems = [];

ValueNotifier<int> cartNotifier = ValueNotifier(0);

int getCartCount() {
  return cartItems.length;
}