import 'package:crypto_project/screens/navigation/routes.dart';
import 'package:crypto_project/styles/myAppColor.dart';
import 'package:flutter/material.dart';

import '../modules/onBoardingModule.dart';

class ThirdOnBoarding extends StatelessWidget {
  static const routeName = 'thirdOnBoarding';

  const ThirdOnBoarding({super.key});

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
                imagePath: 'assets/images/thirdOnBoardingLogo.png',
                title: 'Transact fast and easy',
                description:'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore.',
                onClick: (){
                  Navigator.pushNamed(context, Routes.authScreen);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
