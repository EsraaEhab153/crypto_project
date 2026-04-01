import 'package:flutter/material.dart';
import '../../styles/myAppColor.dart';

class GridItem extends StatelessWidget {
  String imagePath;
  String title;
  GridItem({
    super.key,
    required this.imagePath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      decoration: BoxDecoration(
        color: MyAppColors.darkSurface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Image.asset(imagePath,width: 50,),
          Text(
            title,
            style: TextStyle(
              fontSize: 10,
              color: MyAppColors.white,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}