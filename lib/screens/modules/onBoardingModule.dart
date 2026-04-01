import 'package:flutter/material.dart';

import '../../styles/myAppColor.dart';

class OnBoardingWidget extends StatelessWidget {
  String imagePath;
  String title;
  String description;
  Function onClick;

  OnBoardingWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          imagePath,
          width: MediaQuery.of(context).size.width * 0.6,
          height: MediaQuery.of(context).size.height * 0.5,
        ),
        Text(title, style: TextStyle(color: MyAppColors.white, fontSize: 20)),
        Text(description, style: TextStyle(color: MyAppColors.grey)),
        SizedBox(height: MediaQuery.of(context).size.height * 0.15),
        ElevatedButton(
          onPressed: () {
            onClick();
          },
          style: ElevatedButton.styleFrom(
            fixedSize: Size(
              MediaQuery.of(context).size.width * 0.5,
              MediaQuery.of(context).size.height * 0.07,
            ),
            backgroundColor: MyAppColors.secondary,
            padding: EdgeInsets.symmetric(
              vertical: MediaQuery.of(context).size.height * 0.014,
              horizontal: MediaQuery.of(context).size.width * 0.02,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                MediaQuery.of(context).size.width * 0.05,
              ),
            ),
          ),
          child: Text('Next', style: TextStyle(color: MyAppColors.black)),
        ),
      ],
    );
  }
}
