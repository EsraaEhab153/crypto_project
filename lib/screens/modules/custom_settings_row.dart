import 'package:flutter/material.dart';

import '../../styles/myAppColor.dart';

class custome_settings_row extends StatelessWidget {
  String imagePath;
  String title;
  String selectedValue;

  custome_settings_row({
    super.key,
    required this.imagePath,
    required this.title,
    required this.selectedValue,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Image.asset(imagePath,width: 50,),
            Text(
              title,
              style: TextStyle(color: MyAppColors.lightGrey, fontSize: 14),
            ),
          ],
        ),
        Row(
          children: [
            Text(
              selectedValue,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: MyAppColors.grey, fontSize: 14),
            ),
            Icon(Icons.arrow_forward, color: MyAppColors.grey),
          ],
        ),
      ],
    );
  }
}