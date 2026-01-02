import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 136,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 45, right: 45),
              child: SizedBox(
                  height: 350,
                  width: 350,
                  child: SvgPicture.asset('assets/onborading_assets/1.svg')),
            ),
            const SizedBox(
              height: 31,
            ),
            const Text(
              "Find Blood",
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black),
            ),
            const SizedBox(
              height: 45,
              width: 274,
              child: Text(
                "Now you can easily find and donate blood through this app",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black),
                textAlign: TextAlign.center,
              ),
            )
          ],
        ),
      ),
    );
  }
}
