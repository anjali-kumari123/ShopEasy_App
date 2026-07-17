import 'package:flutter/material.dart';

import '../model/cart_model.dart';
import '../shared_preferences/shared_pref_helper.dart';

class CartProvider extends ChangeNotifier {
  List<CartModel> cart = [];

  CartProvider() {
    loadCart();
  }

  void loadCart() {
    cart = SharedPrefHelper.getCart();
    notifyListeners();
  }

  // Total Cart Items Count
  int get cartCount => cart.length;

  // Total Quantity Count (Optional)
  int get totalQuantity {
    int count = 0;
    for (var item in cart) {
      count += item.quantity;
    }
    return count;
  }

  // Add to Cart
  Future<bool> addToCart(CartModel item) async {
    int index = cart.indexWhere(
          (e) => e.product.id == item.product.id,
    );

    if (index != -1) {
      return false;
    }

    cart.add(item);

    await SharedPrefHelper.saveCart(cart);

    notifyListeners();

    return true;
  }

  // Remove Item
  Future<void> removeCart(int index) async {
    cart.removeAt(index);

    await SharedPrefHelper.saveCart(cart);
    notifyListeners();
  }

  Future<void> clearCart() async {
    cart.clear();
    await SharedPrefHelper.clearCart();

    notifyListeners();
  }
  // Increase Quantity
  Future<void> increaseQuantity(int index) async {
    cart[index].quantity++;

    await SharedPrefHelper.saveCart(cart);
    notifyListeners();
  }

  // Decrease Quantity
  Future<void> decreaseQuantity(int index) async {
    if (cart[index].quantity > 1) {
      cart[index].quantity--;

      await SharedPrefHelper.saveCart(cart);
      notifyListeners();
    }
  }


  // Total Price
  double get totalPrice {
    double total = 0;

    for (var item in cart) {
      total += item.product.price * item.quantity;
    }

    return total;
  }
}