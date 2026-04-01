import 'package:flutter/material.dart';

import '../styles/myAppColor.dart';
import 'modules/custom_profile_row.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: MyAppColors.darkBackground.withAlpha(0),
        title: Text(
          "Profile",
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
        flexibleSpace: Container(
          width: 400,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                MyAppColors.darkBackground,
                MyAppColors.darkBackground.withAlpha(0),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      MyAppColors.darkBackground.withAlpha(0),
                      MyAppColors.primary.withAlpha(100),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              CircleAvatar(
                radius: 55,
                backgroundImage: AssetImage("assets/images/dummy_image.png"),
              ),
            ],
          ),
          Text(
            "User123",
            style: TextStyle(
              color: MyAppColors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Divider(thickness: 0.25),
          custom_profile_row(title: "Username", currentValue: "Username1234"),
          Divider(thickness: 0.25),
          custom_profile_row(title: "Email", currentValue: "example@gmail.com"),
          Divider(thickness: 0.25),
          custom_profile_row(
            title: "Mobile Number",
            currentValue: "0123456789",
          ),
          Divider(thickness: 0.25),
          custom_profile_row(title: "Password", currentValue: "*********"),
          Divider(thickness: 0.25),
        ],
      ),
    );
  }
}
