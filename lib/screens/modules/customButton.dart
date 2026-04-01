
import 'package:flutter/material.dart';

import '../../styles/myAppColor.dart';
import '../navigation/routes.dart';

class CustomButton extends StatelessWidget {
  String lable;
   CustomButton({
    super.key,
    required this.lable
  });


  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () {
            // onClick;
            Navigator.pushNamed(context, Routes.homeScreen);
          },
          style: ElevatedButton.styleFrom(
            fixedSize: Size(
              MediaQuery.of(context).size.width * 0.8,
              MediaQuery.of(context).size.height * 0.07,
            ),
            backgroundColor: MyAppColors.secondary,
            padding: EdgeInsets.symmetric(
              vertical: MediaQuery.of(context).size.height * 0.014,
              horizontal: MediaQuery.of(context).size.width * 0.1,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                MediaQuery.of(context).size.width * 0.05,
              ),
            ),
          ),
          child: Text(lable, style: TextStyle(color: MyAppColors.black)),
        ),
      ],
    );
  }
}