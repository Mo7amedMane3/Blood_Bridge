import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/components/coupon_item.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Coupons extends StatelessWidget {
  const Coupons({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: const AppAppbar(title: "Coupons"),
      floatingActionButton: const Chatbotbutton(),
      bottomNavigationBar: const SizedBox(
        height: 94,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SvgPicture.asset("assets/settings/couponimg.svg"),
              const CouponItem(image: "assets/labs/alfa.png", disAmount: 10),
              const CouponItem(image: "assets/labs/ma3mal.png", disAmount: 20),
              const CouponItem(image: "assets/labs/mokhtaber.png", disAmount: 30),
            ],
          ),
        ),
      ),
    );
  }
}
