import 'package:flutter/material.dart';
import '../../styles/myAppColor.dart';

class custom_profile_row extends StatelessWidget {
  String title;
  String currentValue;

  custom_profile_row({
    super.key,
    required this.title,
    required this.currentValue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(color: MyAppColors.lightGrey, fontSize: 16),
          ),
          Row(
            children: [
              Text(
                currentValue,
                style: TextStyle(color: MyAppColors.grey, fontSize: 16),
              ),
              Icon(Icons.arrow_forward, color: MyAppColors.grey),
            ],
          ),
        ],
      ),
    );
  }
}