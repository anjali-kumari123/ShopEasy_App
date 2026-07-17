import 'package:ecomerce_app/shared_preferences/shared_pref_helper.dart';
import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'navigatoion_bar_screen.dart';
import 'onbording_screen1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkUser();
  }

  void checkUser() async {
    await Future.delayed(Duration(seconds: 2));

    if (SharedPrefHelper.getLogin()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => NavigatoionBarScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffaed99a),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 80),
            Container(
              height: 95,
              width: 95,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),

              child: Image.asset("assets/images/img.png", fit: BoxFit.cover),
            ),
            SizedBox(height: 10),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Shop",
                    style: TextStyle(
                      color: Color(0xff050b0b),
                      fontSize: 33,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: "Easy",
                    style: TextStyle(
                      color: Color(0xff0B6E4F),
                      fontSize: 33,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 7),
            Text(
              "Best Products, Best Prices",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
            ),
            SizedBox(height: 80),
            Center(
              child: CircularProgressIndicator(
                color: Color(0xff0B6E4F),
                // backgroundColor: Color(0xff050b0b),
                strokeWidth: 3,
              ),
            ),
            SizedBox(height: 7),
            Text("Loading..."),
          ],
        ),
      ),
    );
  }
}
