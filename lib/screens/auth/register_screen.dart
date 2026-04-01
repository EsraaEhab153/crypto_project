import 'package:flutter/material.dart';

import '../../styles/myAppColor.dart';
import '../modules/customButton.dart';
import '../modules/custome_text_formfield.dart';

class RegisterScreen extends StatefulWidget {
  static const String routeName = 'login_screen';

  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  bool obSecure = true;
  bool isLogin = true;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.darkSurface,
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: MediaQuery.of(context).size.width * 0.06,
              horizontal: MediaQuery.of(context).size.width * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sign Up',
                  style: TextStyle(
                    color: MyAppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.06),
                Text("Email", style: TextStyle(color: MyAppColors.lightGrey)),
                CustomTextFormField(
                  label: 'Enter your Email',
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please Enter Email';
                    }
                    final bool emailValid = RegExp(
                      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                    ).hasMatch(text);
                    if (!emailValid) {
                      return 'Please Enter Valid Email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.06),
                Text(
                  "password",
                  style: TextStyle(color: MyAppColors.lightGrey),
                ),
                CustomTextFormField(
                  label: 'Enter your Password',
                  sufIcon: obSecure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility,
                  controller: passwordController,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please Enter Password';
                    }
                    if (text.length < 6) {
                      return 'Password must be at least 6 chars.';
                    }
                    return null;
                  },
                  obscureText: obSecure,
                  onPressed: () {
                    setState(() {
                      obSecure = !obSecure;
                    });
                  },
                ),
                InkWell(
                  onTap: () {},
                  child: const Text(
                    'forget password ?',
                    style: TextStyle(color: MyAppColors.primary),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                CustomButton(lable: "Sign up"),
                SizedBox(height: MediaQuery.of(context).size.height * 0.015),
                Center(
                  child: Text(
                    "or Login with",
                    style: TextStyle(color: MyAppColors.lightGrey),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.015),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MyAppColors.white,
                        fixedSize: Size(
                          MediaQuery.of(context).size.width * 0.4,
                          MediaQuery.of(context).size.width * 0.12,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: MediaQuery.of(context).size.height * 0.014,
                          horizontal: MediaQuery.of(context).size.width * 0.05,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            MediaQuery.of(context).size.width * 0.04,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/images/facbook.png",
                            width: 30,
                            height: 30,
                          ),

                          Text(
                            "Facebook",
                            style: TextStyle(
                              color: MyAppColors.black,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MyAppColors.white,
                        fixedSize: Size(
                          MediaQuery.of(context).size.width * 0.4,
                          MediaQuery.of(context).size.width * 0.12,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: MediaQuery.of(context).size.height * 0.014,
                          horizontal: MediaQuery.of(context).size.width * 0.05,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            MediaQuery.of(context).size.width * 0.04,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/images/google.png",
                            width: 30,
                            height: 30,
                          ),

                          Text(
                            "Google",
                            style: TextStyle(
                              color: MyAppColors.black,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.015),
                Center(child: Image.asset("assets/images/fingerprint.png"))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
