import 'package:ecomerce_app/Screens_directory/profile_Screen.dart';
import 'package:ecomerce_app/Screens_directory/wishlist_data.dart';
import 'package:ecomerce_app/Screens_directory/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/cart_provider.dart';
import '../provider/wishlist_provider.dart';
import 'cart_directory/cart_data.dart';
import 'cart_directory/cart_screen.dart';
import 'home_screen.dart';

class NavigatoionBarScreen extends StatefulWidget {
  final int currentIndex;

  const NavigatoionBarScreen({super.key, this.currentIndex = 0});

  @override
  State<NavigatoionBarScreen> createState() => _NavigatoionBarScreenState();
}

class _NavigatoionBarScreenState extends State<NavigatoionBarScreen> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.currentIndex;
  }

  Widget wishlistIcon(bool isActive) {
    return Consumer<WishlistProvider>(
      builder: (context, wishlistProvider, child) {
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(
              isActive
                  ? Icons.favorite
                  : Icons.favorite_outline,
            ),

            if (wishlistProvider.wishlistCount > 0)
              Positioned(
                right: -6,
                top: -5,
                child: Container(
                  alignment: Alignment.center,
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    wishlistProvider.wishlistCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
  Widget cartIcon(bool isActive) {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(
              isActive
                  ? Icons.shopping_cart
                  : Icons.shopping_cart_outlined,
            ),

            if (cartProvider.cartCount > 0)
              Positioned(
                right: -6,
                top: -5,
                child: Container(
                  alignment: Alignment.center,
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    cartProvider.cartCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
  final List<Widget> screens = [
    HomeScreen(),
    CartScreen(),
    WishlistScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Color(0xff0B6E4F),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          print(index);
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: ValueListenableBuilder<int>(
              valueListenable: cartNotifier,
              builder: (context, value, child) {
                return cartIcon(false);
              },
            ),
            activeIcon: ValueListenableBuilder<int>(
              valueListenable: cartNotifier,
              builder: (context, value, child) {
                return cartIcon(true);
              },
            ),
            label: "Cart",
          ),

          BottomNavigationBarItem(
            icon: ValueListenableBuilder<int>(
              valueListenable: wishlistNotifier,
              builder: (context, value, child) {
                return wishlistIcon(false);
              },
            ),
            activeIcon: ValueListenableBuilder<int>(
              valueListenable: wishlistNotifier,
              builder: (context, value, child) {
                return wishlistIcon(true);
              },
            ),
            label: "Wishlist",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
