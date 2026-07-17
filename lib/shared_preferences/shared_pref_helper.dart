import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../model/cart_model.dart';
import '../model/wishlist_model.dart';

class SharedPrefHelper {
  static SharedPreferences? _preferences;

  /// Initialize

  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  /// Save User Data

  static Future<bool> saveUser({
    required String name,
    required String email,
    required String address,
    required String password,
  }) async {
    await _preferences!.setString("name", name);
    await _preferences!.setString("email", email);
    await _preferences!.setString("address", address);
    await _preferences!.setString("password", password);
    return true;
  }

  /// Get User Data

  static String getName() {
    return _preferences?.getString("name") ?? "";
  }

  static String getEmail() {
    return _preferences?.getString("email") ?? "";
  }

  static String getAddress() {
    return _preferences?.getString("address") ?? "";
  }

  static String getPassword() {
    return _preferences?.getString("password") ?? "";
  }

  // Login Status Save
  static Future<void> setLogin(bool value) async {
    await _preferences!.setBool("isLogin", value);
  }

  // Login Status Get
  static bool getLogin() {
    return _preferences?.getBool("isLogin") ?? false;
  }

  // Logout
  // static Future<void> logout() async {
  //   await _preferences!.setBool("isLogin", false);
  // }

  // Save Cart
  static Future<void> saveCart(List<CartModel> cart) async {
    List<String> data = cart.map((e) => jsonEncode(e.toJson())).toList();

    await _preferences!.setStringList("cart", data);
  }

  // Load Cart
  static List<CartModel> getCart() {
    List<String> data = _preferences?.getStringList("cart") ?? [];

    return data.map((e) => CartModel.fromJson(jsonDecode(e))).toList();
  }

  static Future<void> clearCart() async {
    await _preferences!.remove("cart");
  }

  ///Save Wishlist
  static Future<void> saveWishlist(List<WishlistModel> wishlist) async {
    List<String> data = wishlist.map((e) => jsonEncode(e.toJson())).toList();

    await _preferences!.setStringList("wishlist", data);
  }

  ///Get Wishlist
  static List<WishlistModel> getWishlist() {
    List<String> data = _preferences!.getStringList("wishlist") ?? [];

    return data.map((e) => WishlistModel.fromJson(jsonDecode(e))).toList();
  }

  /// Login Check

  static bool checkLogin(String email, String password) {
    String savedEmail = getEmail();
    String savedPassword = getPassword();

    print("Saved Email: $savedEmail");
    print("Saved Password: $savedPassword");

    print("Entered Email: $email");
    print("Entered Password: $password");

    return savedEmail == email && savedPassword == password;
  }

  static Future<void> logout() async {
    await _preferences!.clear();
  }

  static bool isRegistered() {
    String email = _preferences?.getString("email") ?? "";
    return email.isNotEmpty;
  }
}
