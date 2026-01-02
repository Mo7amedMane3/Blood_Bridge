import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppAppbar extends StatefulWidget implements PreferredSizeWidget {
  const AppAppbar(
      {super.key,
      required this.title,
      this.color = AppColors.white,
      this.color2 = AppColors.black});
  final String title;
  final Color color;
  final Color color2;

  @override
  State<AppAppbar> createState() => _AppAppbarState();

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _AppAppbarState extends State<AppAppbar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: widget.color,
      scrolledUnderElevation: 0,
      title: Text(
        widget.title,
        style: TextStyle(
            fontSize: 24, fontWeight: FontWeight.w700, color: widget.color2),
      ),
      centerTitle: true,
      leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: SvgPicture.asset(
            "assets/main_svg/back.svg",
            colorFilter: ColorFilter.mode(widget.color2, BlendMode.srcIn),
          )),
    );
  }
}
