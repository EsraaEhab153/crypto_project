import 'package:flutter/material.dart';
import 'package:crypto_project/screens/auth/register_screen.dart';
import 'package:crypto_project/styles/myAppColor.dart';
import 'package:flutter/material.dart';

import '../auth/login_screen.dart';

class MarketTab extends StatefulWidget {
  const MarketTab({super.key});

  @override
  State<MarketTab> createState() => _MarketTabState();
}

class _MarketTabState extends State<MarketTab> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.darkBackground,
      body: Column(
        children: [
          const SizedBox(height: 40),
          Container(
            width: MediaQuery.of(context).size.width * 0.7,
            height: MediaQuery.of(context).size.height * 0.06,
            decoration: BoxDecoration(
              color: MyAppColors.darkSurface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isLogin = true;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: isLogin
                          ? MyAppColors.darkBackground
                          : MyAppColors.darkSurface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Convert",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isLogin = false;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: !isLogin
                          ? MyAppColors.darkBackground
                          : MyAppColors.darkSurface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Spot",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isLogin = false;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: !isLogin
                          ? MyAppColors.darkBackground
                          : MyAppColors.darkSurface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Margin",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  MarketItem(),
                  Divider(thickness: 0.25),
                  MarketItem(),
                  Divider(thickness: 0.25),
                  MarketItem(),
                  Divider(thickness: 0.25),
                  MarketItem(),
                  Divider(thickness: 0.25),
                  MarketItem(),
                  Divider(thickness: 0.25),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    height: 50,
                    decoration: BoxDecoration(
                      color: MyAppColors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: MyAppColors.lightGrey,
                      ),

                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add,color: MyAppColors.lightGrey,),
                        SizedBox(width: 10,),
                        Text("add Favorite",style: TextStyle(color: MyAppColors.lightGrey),)
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MarketItem extends StatelessWidget {
  const MarketItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset("assets/images/bit_coin.png"),
        Column(
          children: [
            Text("Bitcoin", style: TextStyle(color: MyAppColors.lightGrey)),
            Text("BTC", style: TextStyle(color: MyAppColors.grey)),
          ],
        ),
        Image.asset("assets/images/chart.png"),
        Column(
          children: [
            Text("32,635", style: TextStyle(color: MyAppColors.lightGrey)),
            Text("+8%", style: TextStyle(color: MyAppColors.primary)),
          ],
        ),
      ],
    );
  }
}
