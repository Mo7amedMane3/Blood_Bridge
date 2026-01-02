import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/screens/home/main.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Sidemenu extends StatelessWidget {
  const Sidemenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.white,
      child: Material(
        color: AppColors.white,
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                const Spacer(
                  flex: 1,
                ),
                SizedBox(
                    height: 80,
                    width: 65,
                    child: Image.asset("assets/logo/logo.png")),
                const SizedBox(
                  height: 50,
                ),
                menuItem(
                    image: "assets/sidemenu/profile.svg",
                    title: "Profile",
                    onClicked: () =>
                        Navigator.pushReplacement(context, MaterialPageRoute(
                          builder: (context) {
                            return const Main(
                              isprofile: true,
                            );
                          },
                        ))),
                menuItem(
                    image: "assets/sidemenu/about.svg",
                    title: "About Us",
                    onClicked: () =>
                        Navigator.of(context).pushNamed(AppRoutes.aboutus)),
                menuItem(
                    image: "assets/sidemenu/setting.svg",
                    title: "Settings",
                    onClicked: () =>
                        Navigator.of(context).pushNamed(AppRoutes.settings)),
                menuItem(
                    image: "assets/sidemenu/invite.svg",
                    title: "Invite Friends",
                    onClicked: () async => await Share.share("best app ever")),
                menuItem(
                    image: "assets/sidemenu/tips.svg",
                    title: "Tips",
                    onClicked: () =>
                        Navigator.of(context).pushNamed(AppRoutes.tips)),
                menuItem(
                    image: "assets/sidemenu/faq.svg",
                    title: "FAQs",
                    onClicked: () =>
                        Navigator.of(context).pushNamed(AppRoutes.faq)),
                menuItem(
                  image: "assets/sidemenu/logout.svg",
                  title: "Log out",
                  onClicked: () => showDialog(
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
                      text: "   Are you sure, !\nYou want to logout?",
                    ),
                  ),
                ),
                const Spacer(
                  flex: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget menuItem({
    required String image,
    required String title,
    VoidCallback? onClicked,
  }) {
    return ListTile(
      leading: SvgPicture.asset(
        image,
        colorFilter: const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
      ),
      title: Text(
        title,
        style: const TextStyle(
            color: AppColors.black, fontSize: 13, fontWeight: FontWeight.w400),
      ),
      onTap: onClicked,
    );
  }
}
