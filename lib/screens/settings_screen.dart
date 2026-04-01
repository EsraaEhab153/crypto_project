import 'package:crypto_project/styles/myAppColor.dart';
import 'package:flutter/material.dart';

import 'modules/custom_settings_row.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: MyAppColors.darkBackground,
        title: Text(
          "Settings",
          style: TextStyle(
            color: MyAppColors.lightGrey,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: MyAppColors.lightGrey),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 5),
        child: Column(
          children: [
            custome_settings_row(
              imagePath: "assets/images/earth_icon.png",
              title: "Language",
              selectedValue: "English",
            ),
            Divider(thickness: 0.25,),
            custome_settings_row(
              imagePath: "assets/images/dolar_icon.png",
              title: "Currency",
              selectedValue: "USD",
            ),
            Divider(thickness: 0.25,),
            custome_settings_row(
              imagePath: "assets/images/appearance_icon.png",
              title: "Appearance",
              selectedValue: "Use Device Settings",
            ),
            Divider(thickness: 0.25,),
            custome_settings_row(
              imagePath: "assets/images/prefrence_icon.png",
              title: "Preference",
              selectedValue: "Customize",
            ),
            Divider(thickness: 0.25,),
            custome_settings_row(
              imagePath: "assets/images/aboutus_icon.png",
              title: "About Us",
              selectedValue: "v1.2.3",
            ),
          ],
        ),
      ),
    );
  }
}