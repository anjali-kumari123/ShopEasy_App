import 'package:ecomerce_app/provider/cart_provider.dart';
import 'package:ecomerce_app/provider/category_provider.dart';
import 'package:ecomerce_app/provider/product_provider.dart';
import 'package:ecomerce_app/provider/wishlist_provider.dart';
import 'package:ecomerce_app/shared_preferences/shared_pref_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Screens_directory/cart_directory/cart_data.dart';
import 'Screens_directory/home_screen.dart';
import 'Screens_directory/login_screen.dart';
import 'Screens_directory/onbording_screen1.dart';
import 'Screens_directory/onbording_screen2.dart';
import 'Screens_directory/splash_screen.dart';
import 'Screens_directory/wishlist_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SharedPrefHelper.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => CategoryProvider(),
        ),
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => WishlistProvider()),
        ChangeNotifierProvider(
          create: (context) => ProductProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: LoginScreen(),
      home: SplashScreen(),
    );
  }
}
