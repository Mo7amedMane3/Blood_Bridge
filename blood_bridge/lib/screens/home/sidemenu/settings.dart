import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppbar(title: "Settings"),
      extendBody: true,
      floatingActionButton: const Chatbotbutton(),
      bottomNavigationBar: const SizedBox(
        height: 94,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              color: AppColors.white,
              elevation: 4,
              child: ListTile(
                shape: Border.all(
                  style: BorderStyle.none,
                ),
                leading: SvgPicture.asset("assets/settings/edit.svg"),
                title: Text("Edit account",
                    style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        shadows: [
                          Shadow(
                              color: AppColors.black.withOpacity(0.3),
                              offset: const Offset(0, 4),
                              blurRadius: 4)
                        ])),
                trailing: Image.asset("assets/settings/arrow.png"),
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.edit);
                },
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: AppColors.white,
              elevation: 4,
              child: ListTile(
                shape: Border.all(
                  style: BorderStyle.none,
                ),
                leading: SvgPicture.asset("assets/settings/privacy.svg"),
                title: Text("Privacy & policy",
                    style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        shadows: [
                          Shadow(
                              color: AppColors.black.withOpacity(0.3),
                              offset: const Offset(0, 4),
                              blurRadius: 4)
                        ])),
                trailing: Image.asset("assets/settings/arrow.png"),
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.privacy);
                },
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: AppColors.white,
              elevation: 4,
              child: ListTile(
                shape: Border.all(
                  style: BorderStyle.none,
                ),
                leading: SvgPicture.asset("assets/settings/help.svg"),
                title: Text("Help support",
                    style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        shadows: [
                          Shadow(
                              color: AppColors.black.withOpacity(0.3),
                              offset: const Offset(0, 4),
                              blurRadius: 4)
                        ])),
                trailing: Image.asset("assets/settings/arrow.png"),
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.help);
                },
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: AppColors.white,
              elevation: 4,
              child: ListTile(
                shape: Border.all(
                  style: BorderStyle.none,
                ),
                leading: SvgPicture.asset("assets/settings/coupon.svg"),
                title: Text("Coupons",
                    style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        shadows: [
                          Shadow(
                              color: AppColors.black.withOpacity(0.3),
                              offset: const Offset(0, 4),
                              blurRadius: 4)
                        ])),
                trailing: Image.asset("assets/settings/arrow.png"),
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.coupons);
                },
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: AppColors.white,
              elevation: 4,
              child: ListTile(
                shape: Border.all(
                  style: BorderStyle.none,
                ),
                leading: SvgPicture.asset("assets/settings/logout.svg"),
                title: Text("Logout",
                    style: TextStyle(
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        shadows: [
                          Shadow(
                              color: AppColors.black.withOpacity(0.3),
                              offset: const Offset(0, 4),
                              blurRadius: 4)
                        ])),
                trailing: Image.asset("assets/settings/arrow.png"),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => CustomDialogCustom(
                      buttontext: "Logout",
                      onPressed: () async {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.remove('token');
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          AppRoutes.rescreen,
                          (route) => false,
                        );
                      },
                      text: "    Are you sure, !\nYou want to logout?",
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
