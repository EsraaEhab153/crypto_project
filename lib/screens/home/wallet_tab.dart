import 'package:flutter/material.dart';
import 'package:crypto_project/styles/myAppColor.dart';


class WalletsTab extends StatefulWidget {
  const WalletsTab({super.key});

  @override
  State<WalletsTab> createState() => _WalletsTabState();
}

class _WalletsTabState extends State<WalletsTab> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.darkBackground,
      body: Column(
        children: [
          const SizedBox(height: 40),
          Container(
            width: MediaQuery.of(context).size.width * 0.9,
            height: MediaQuery.of(context).size.height * 0.06,
            decoration: BoxDecoration(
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
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isLogin
                          ? MyAppColors.primary
                          : MyAppColors.darkSurface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      "Deposit",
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
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: !isLogin
                          ? MyAppColors.primary
                          : MyAppColors.darkSurface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      "Withdraw",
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
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: !isLogin
                          ? MyAppColors.primary
                          : MyAppColors.darkSurface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      "Transfer",
                      style: TextStyle(color: Colors.white, fontSize: 10),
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
       Row(
         children: [
           Image.asset("assets/images/bit_coin.png"),
           SizedBox(width: 10,),
           Column(
             children: [
               Text("Bitcoin", style: TextStyle(color: MyAppColors.lightGrey)),
               Text("BTC", style: TextStyle(color: MyAppColors.grey)),
             ],
           ),
         ],
       ),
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
