import 'package:crypto_project/screens/home/trade_tab.dart';
import 'package:crypto_project/screens/home/wallet_tab.dart';
import 'package:crypto_project/screens/navigation/routes.dart';
import 'package:crypto_project/styles/myAppColor.dart';
import 'package:flutter/material.dart';

import 'activity_tab.dart';
import 'home_tab.dart';
import 'marketTab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIcon = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.darkBackground,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, Routes.profileScreen);
                  },
                  child: CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage("assets/images/dummy_image.png"),
                  ),
                ),
                Container(
                  width: 100,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset("assets/images/search.png"),
                      Image.asset("assets/images/scanner.png"),
                      Image.asset("assets/images/notification.png"),
                      InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, Routes.settingsScreen);
                        },
                          child: Icon(Icons.settings,color: MyAppColors.primary,))
                    ],
                  ),
                ),
              ],
            ),
            Expanded(
              child: tabs[selectedIcon],
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 24),
        decoration: BoxDecoration(
          color: MyAppColors.darkSurface,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            backgroundColor: Colors.transparent,
            selectedItemColor: MyAppColors.primary,
            unselectedItemColor: MyAppColors.grey,
            currentIndex: selectedIcon,
            onTap: (index) {
              setState(() {
                selectedIcon = index;
              });
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_bag),
                label: 'Markets', // Capitalized for consistency
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.attach_money),
                label: 'Trades',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.receipt_long),
                label: 'Activity',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.wallet),
                label: 'Wallets',
              ),
            ],
          ),
        ),
      ),
    );
  }

List<Widget> tabs = [
  HomeTab(),
  MarketTab(),
  TradeTab(),
  ActivityTab(),
  WalletsTab(),
];
}