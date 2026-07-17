import 'package:ecomerce_app/Screens_directory/login_screen.dart';
import 'package:flutter/material.dart';

import '../shared_preferences/shared_pref_helper.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isVisible = false;
  bool isVisible2 = false;
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmpassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ListTile(
                      leading: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back_ios_new_outlined),
                      ),
                    ),
                    SizedBox(height: 40),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Create",
                            style: TextStyle(
                              color: Color(0xff050b0b),
                              fontSize: 31,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: " Account",
                            style: TextStyle(
                              color: Color(0xff016548),
                              fontSize: 31,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Text(
                      "Login to continue shopping",
                      style: TextStyle(fontSize: 15, color: Color(0xff050b0b)),
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsets.only(left: 17, right: 17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),

                      TextFormField(
                        controller: name,
                        decoration: InputDecoration(
                          hintText: "Full Name",
                          prefixIcon: Icon(
                            Icons.person_outline,
                            color: Color(0xff0B6E4F),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter your name";
                          }
                        },
                      ),
                      // SizedBox(height: 15),
                      // TextFormField(
                      //   controller: address,
                      //   decoration: InputDecoration(
                      //     hintText: "Address",
                      //     prefixIcon: Icon(
                      //       Icons.home_outlined,
                      //       color: Color(0xff0B6E4F),
                      //     ),
                      //     contentPadding: EdgeInsets.symmetric(
                      //       vertical: 14,
                      //       horizontal: 12,
                      //     ),
                      //     border: OutlineInputBorder(
                      //       borderRadius: BorderRadius.circular(14),
                      //     ),
                      //   ),
                      //   validator: (value) {
                      //     if (value == null || value.trim().isEmpty) {
                      //       return "Please enter Address";
                      //     }
                      //   },
                      // ),

                      SizedBox(height: 15),
                      TextFormField(
                        controller: email,
                        decoration: InputDecoration(
                          hintText: "Email Address",
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: Color(0xff0B6E4F),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter email";
                          }

                          if (!value.contains("@") || !value.contains(".")) {
                            return "Enter valid email";
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 15),
                      TextFormField(
                        keyboardType: TextInputType.number,
                        controller: password,
                        obscureText: !isVisible2,
                        decoration: InputDecoration(
                          hintText: "Password",
                          prefixIcon: Icon(
                            Icons.lock_outline,
                            color: Color(0xff0B6E4F),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isVisible2
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: Color(0xff0B6E4F),
                            ),
                            onPressed: () {
                              setState(() {
                                isVisible2 = !isVisible2;
                              });
                            },
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter password";
                          }

                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }

                          return null;
                        },
                      ),

                      SizedBox(height: 15),

                      TextFormField(
                        controller: confirmpassword,
                        keyboardType: TextInputType.number,
                        obscureText: !isVisible,
                        decoration: InputDecoration(
                          hintText: "Confirm Password",
                          prefixIcon: Icon(
                            Icons.lock_outline,
                            color: Color(0xff0B6E4F),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isVisible
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: Color(0xff0B6E4F),
                            ),
                            onPressed: () {
                              setState(() {
                                isVisible = !isVisible;
                              });
                            },
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please confirm password";
                          }

                          if (value != password.text) {
                            return "Passwords do not match";
                          }

                          return null;
                        },
                      ),
                      SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              await SharedPrefHelper.saveUser(
                                name: name.text.trim(),
                                email: email.text.trim(),
                                address: address.text.trim(),
                                password: password.text.trim(),

                              );
                              print("Saved Email : ${SharedPrefHelper.getEmail()}");
                              print("Saved Password : ${SharedPrefHelper.getPassword()}");

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  backgroundColor: Colors.green,
                                  content: Text("Registration Successful"),
                                ),
                              );

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                                ),
                              );
                            }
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
                                colors: [Color(0xff016548), Color(0xff016548)],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Container(
                              alignment: Alignment.center,
                              child: Text(
                                "Register",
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

                      SizedBox(height: 17),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Expanded(
                              child: Divider(color: Colors.grey, thickness: 1),
                            ),

                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                "Or continue with",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),

                            Expanded(
                              child: Divider(color: Colors.grey, thickness: 1),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 18),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          socialButton("assets/images/google.png", "Google"),
                          socialButton("assets/images/apple.png", "Apple"),
                        ],
                      ),
                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Already have an account? "),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                                ),
                              );
                            },
                            child: Text(
                              "Login",
                              style: TextStyle(
                                color: Color(0xff016548),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget socialButton(String image, String text) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 22, vertical: 12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(image, width: 24, height: 24),
        SizedBox(width: 12),
        Text(text, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      ],
    ),
  );
}
