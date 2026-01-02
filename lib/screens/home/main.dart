import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/config/data/cubit/user_info/userinfo_cubit.dart';

import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/screens/home/community.dart';
import 'package:blood_bridge/screens/donate/donate.dart';
import 'package:blood_bridge/screens/home/home.dart';
import 'package:blood_bridge/screens/home/profile/profile.dart';
import 'package:blood_bridge/screens/home/request.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class Main extends StatefulWidget {
  const Main({super.key, this.isprofile = false, this.idonation = false});
  final bool isprofile;
  final bool idonation;

  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> {
  Menus page = Menus.home;
  Menus pages() {
    if (!widget.isprofile && widget.idonation) {
      return page = Menus.donate;
    } else if (widget.isprofile && !widget.idonation) {
      return page = Menus.profile;
    }

    return page;
  }

  @override
  void initState() {
    UserinfoCubit.get(context).fetchUser();
    pages();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserinfoCubit, UserinfoState>(
      listener: (context, state) {
        if (state is UserFailure) {
          showDialog(
              context: context,
              builder: (context) => CustomDialogCustom(
                    text: state.error,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    iscancel: false,
                  ));
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.singin,
            (route) => false,
          );
        }
      },
      builder: (context, state) {
        if (state is UserLoading) {
          return Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              color: AppColors.white,
              child: const Center(child: Loading()));
        } else if (state is UserSuccess) {
          return Scaffold(
            floatingActionButton: const Chatbotbutton(),
            extendBody: true,
            body: _page[page.index],
            bottomNavigationBar: CustnmNVBar(
              page: page,
              onTap: (value) {
                setState(() {
                  page = value;
                });
              },
            ),
          );
        } else {
          return Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              color: AppColors.white,
              child: const Center(child: Loading()));
        }
      },
    );
  }
}

List _page = [
  const Home(),
  const Request(),
  const Donate(),
  const Community(),
  const Profile(),
];

enum Menus { home, request, donate, community, profile }

class CustnmNVBar extends StatelessWidget {
  final Menus page;
  final ValueChanged<Menus> onTap;
  const CustnmNVBar({super.key, required this.page, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 94,
      child: Stack(children: [
        Container(
          margin: const EdgeInsets.only(top: 20),
          width: MediaQuery.of(context).size.width,
          decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10), topRight: Radius.circular(10))),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              page == Menus.home
                  ? custumeNvitem(
                      "Home",
                      "assets/navBar/home.svg",
                      12,
                      11,
                    )
                  : SizedBox(
                      width: 54,
                      child: IconButton(
                        icon: SvgPicture.asset(
                          "assets/navBar/home.svg",
                        ),
                        onPressed: () => onTap(Menus.home),
                      ),
                    ),
              page == Menus.request
                  ? custumeNvitem(
                      "Request",
                      "assets/navBar/request.svg",
                      12,
                      9,
                    )
                  : SizedBox(
                      width: 54,
                      child: IconButton(
                        icon: SvgPicture.asset(
                          "assets/navBar/request.svg",
                        ),
                        onPressed: () => onTap(Menus.request),
                      ),
                    ),
              page == Menus.donate
                  ? custumeNvitem(
                      "Donate",
                      "assets/navBar/donate.svg",
                      10,
                      9,
                    )
                  : SizedBox(
                      width: 54,
                      child: IconButton(
                        icon: SvgPicture.asset(
                          "assets/navBar/donate.svg",
                        ),
                        onPressed: () => onTap(Menus.donate),
                      ),
                    ),
              page == Menus.community
                  ? custumeNvitem(
                      "Community",
                      "assets/navBar/community.svg",
                      10,
                      10,
                    )
                  : SizedBox(
                      width: 54,
                      child: IconButton(
                        icon: SvgPicture.asset(
                          "assets/navBar/community.svg",
                        ),
                        onPressed: () => onTap(Menus.community),
                      ),
                    ),
              page == Menus.profile
                  ? custumeNvitem(
                      "Profile",
                      "assets/navBar/profile.svg",
                      10,
                      9,
                    )
                  : SizedBox(
                      width: 54,
                      child: IconButton(
                        icon: SvgPicture.asset(
                          "assets/navBar/profile.svg",
                        ),
                        onPressed: () => onTap(Menus.profile),
                      ),
                    ),
            ],
          ),
        ),
      ]),
    );
  }

  Widget custumeNvitem(
    String text,
    String svg,
    double right,
    double top,
  ) {
    return Column(
      children: [
        Stack(children: [
          Container(
            height: 54,
            width: 54,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(200),
                color: AppColors.white),
          ),
          Positioned(
            right: right,
            top: top,
            height: 34,
            width: 34,
            child: SvgPicture.asset(
              svg,
              colorFilter:
                  const ColorFilter.mode(AppColors.primary, BlendMode.srcIn),
            ),
          ),
        ]),
        const SizedBox(
          height: 5,
        ),
        Text(
          text,
          style: const TextStyle(
              color: AppColors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
