import 'package:crypto_project/screens/navigation/routes.dart';
import 'package:crypto_project/screens/onboarding/secondOnBoarding.dart';
import 'package:crypto_project/styles/myAppColor.dart';
import 'package:flutter/material.dart';

import '../modules/onBoardingModule.dart';

class FirstOnBoarding extends StatelessWidget {
  static const routeName = 'firstOnBoarding';

  const FirstOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            color: MyAppColors.darkBackground,
            child: Image.asset(
              'assets/images/onboarding_background.png',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            body: Padding(
              padding: const EdgeInsets.all(10.0),
              child: OnBoardingWidget(
                imagePath: 'assets/images/firstOnboardingLogo.png',
                title: 'Trade Anything AnyWhere',
                description:'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore.',
                onClick: (){
                  print("Button Pressed!");
                  Navigator.pushNamed(context, Routes.secondOnBoarding);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
