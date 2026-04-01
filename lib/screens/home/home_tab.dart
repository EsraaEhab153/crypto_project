import 'package:crypto_project/styles/myAppColor.dart';
import 'package:flutter/material.dart';

import '../modules/grid_item.dart';

class HomeTab extends StatelessWidget {
  List<GridItem> gridItems = [
    GridItem(imagePath: 'assets/images/deposite.png', title: 'Deposit'),
    GridItem(imagePath: 'assets/images/referral.png', title: 'Referral'),
    GridItem(
      imagePath: 'assets/images/grid_trading.png',
      title: 'Grid trading',
    ),
    GridItem(imagePath: 'assets/images/referral.png', title: 'Margin'),
    GridItem(imagePath: 'assets/images/launchepad.png', title: 'LaunchPad'),
    GridItem(imagePath: 'assets/images/saving.png', title: 'Savings'),
    GridItem(imagePath: 'assets/images/liqued_swap.png', title: 'Liquid Swap'),
    GridItem(imagePath: 'assets/images/more.png', title: 'More'),
  ];

  HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.darkBackground,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.3,
              width: double.infinity,
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 3,
                ),
                itemCount: 8,
                itemBuilder: (BuildContext context, int index) {
                  return Container(child: gridItems[index]);
                },
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: MyAppColors.lightGrey,
                borderRadius: BorderRadius.circular(10),
              ),
              width: double.infinity,
              height: 80,
              child: Row(
                children: [
                  Stack(
                    alignment: AlignmentDirectional.center,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        child: Image.asset(
                          "assets/images/items_background.png",
                        ),
                      ),
                      Image.asset("assets/images/Rocket.png", width: 50),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("P2P Trading"),
                      Text(
                        "Bank Transfer, Paypal Revolut...",
                        style: TextStyle(fontSize: 10),
                      ),
                    ],
                  ),
                  Container(
                    width: 10,
                    height: 10,
                    color: MyAppColors.lightGrey,
                    child: Icon(Icons.arrow_forward),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: MyAppColors.lightGrey,
                borderRadius: BorderRadius.circular(10),
              ),
              width: double.infinity,
              height: 80,
              child: Row(
                children: [
                  Stack(
                    alignment: AlignmentDirectional.center,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        child: Image.asset(
                          "assets/images/items_background.png",
                        ),
                      ),
                      Image.asset("assets/images/credit 1.png", width: 50),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("P2P Trading"),
                      Text(
                        "Bank Transfer, Paypal Revolut...",
                        style: TextStyle(fontSize: 10),
                      ),
                    ],
                  ),
                  Container(
                    width: 10,
                    height: 10,
                    color: MyAppColors.lightGrey,
                    child: Icon(Icons.arrow_forward),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Recent Coin",
              style: TextStyle(
                color: MyAppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width * 0.9,
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: 10,
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    height: 100,
                    child: Image.asset("assets/images/recent_coin.png"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
