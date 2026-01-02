import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/screens/borading_screens/screen_1.dart';
import 'package:blood_bridge/screens/borading_screens/screen_2.dart';
import 'package:blood_bridge/screens/borading_screens/screen_3.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboradingScreen extends StatefulWidget {
  const OnboradingScreen({super.key});

  @override
  State<OnboradingScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<OnboradingScreen> {
  final PageController _controller = PageController();
  bool lastpage = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: PageView(
              onPageChanged: (value) {
                setState(() {
                  lastpage = (value == 2);
                });
              },
              controller: _controller,
              children: const [
                Screen1(),
                Screen2(),
                Screen3(),
              ],
            ),
          ),
          Container(
              padding: const EdgeInsets.only(left: 40, right: 40),
              alignment: const Alignment(0, 0.90),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(
                    width: 30,
                  ),
                  SmoothPageIndicator(
                    controller: _controller,
                    count: 3,
                    effect: const ExpandingDotsEffect(
                      expansionFactor: 12,
                      dotHeight: 8,
                      dotWidth: 8,
                      activeDotColor: AppColors.primary,
                      dotColor: AppColors.primary,
                    ),
                  ),
                  lastpage
                      ? GestureDetector(
                          onTap: () async {
                            final prefs = await SharedPreferences.getInstance();
                            prefs.setBool("regscreen", true);
                            Navigator.of(context)
                                .pushReplacementNamed(AppRoutes.rescreen);
                          },
                          child: const Text(
                            "Next",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary),
                          ))
                      : GestureDetector(
                          onTap: () => _controller.nextPage(
                              duration: const Duration(seconds: 1),
                              curve: Curves.ease),
                          child: const Text(
                            "Next",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary),
                          )),
                ],
              )),
        ],
      ),
    );
  }
}
