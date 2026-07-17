import 'package:flutter/material.dart';

import 'login_screen.dart';

class OnbordingScreen3 extends StatefulWidget {
  const OnbordingScreen3({super.key});

  @override
  State<OnbordingScreen3> createState() => _OnbordingScreen3State();
}

class _OnbordingScreen3State extends State<OnbordingScreen3> {
  int currentIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 18, right: 18),
          child: Column(
            children: [
              SizedBox(height: 60),
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsets.only(right: 15),
                  child: TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Skip",
                      style: TextStyle(color: Color(0xff0B6E4F), fontSize: 18),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Image.asset(
                "assets/images/scooter.png",
                height: 310,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 15),
              Text(
                "Fast Delivery",
                style: TextStyle(
                  color: Color(0xff050b0b),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "At Your Doorstep",
                style: TextStyle(
                  color: Color(0xff0B6E4F),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Quick and reliable delivery",
                style: TextStyle(color: Color(0xff050b0b), fontSize: 15),
              ),
              Text(
                "right to your home",
                style: TextStyle(color: Color(0xff050b0b), fontSize: 15),
              ),

              SizedBox(height: 45),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    height: 10,
                    width: currentIndex == index ? 28 : 10,
                    decoration: BoxDecoration(
                      color: currentIndex == index
                          ? Color(0xff0B6E4F)
                          : Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    elevation: 1,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xff016548),
                      Color(0xff016548),],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      child: Text(
                        "Get Started",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
