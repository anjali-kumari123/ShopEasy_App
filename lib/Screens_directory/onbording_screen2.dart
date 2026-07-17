import 'package:flutter/material.dart';

import 'onbording_screen3.dart';

class OnbordingScreen2 extends StatefulWidget {
  const OnbordingScreen2({super.key});

  @override
  State<OnbordingScreen2> createState() => _OnbordingScreen2State();
}

class _OnbordingScreen2State extends State<OnbordingScreen2> {
  int currentIndex = 1;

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
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OnbordingScreen3(),
                        ),
                      );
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
                "assets/images/box.png",
                height: 300,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 20),
              Text(
                "Best Deals",
                style: TextStyle(
                  color: Color(0xff050b0b),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Everyday",
                style: TextStyle(
                  color: Color(0xff0B6E4F),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Get exclusive offers and",
                style: TextStyle(color: Color(0xff050b0b), fontSize: 15),
              ),
              Text(
                "discount on top brands.",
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
                      MaterialPageRoute(
                        builder: (context) => OnbordingScreen3(),
                      ),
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
                        "Next",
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
