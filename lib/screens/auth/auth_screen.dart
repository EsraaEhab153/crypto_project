import 'package:crypto_project/screens/auth/register_screen.dart';
import 'package:crypto_project/styles/myAppColor.dart';
import 'package:flutter/material.dart';

import 'login_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.darkSurface,
      body: Column(
        children: [
          const SizedBox(height: 40),
          Container(
            width: MediaQuery.of(context).size.width*0.9,
            height: MediaQuery.of(context).size.height*0.06,
            decoration: BoxDecoration(
              color: MyAppColors.darkBackground,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isLogin = true;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 5),
                    decoration: BoxDecoration(
                      color: isLogin ? MyAppColors.darkSurface : MyAppColors.darkBackground,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text("Sign In",
                        style: TextStyle(color: Colors.white)),
                  ),
                ),

                const SizedBox(width: 10),

                GestureDetector(
                  onTap: () {
                    setState(() {
                      isLogin = false;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 5),
                    decoration: BoxDecoration(
                      color: !isLogin ? MyAppColors.darkSurface : MyAppColors.darkBackground,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text("Sign Up",
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: isLogin ? const LoginScreen() : const RegisterScreen(),
          ),
        ],
      ),
    );
  }
}