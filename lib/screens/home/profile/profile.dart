import 'package:blood_bridge/config/data/cubit/notification_Toggle/notficaton_toggle_cubit.dart';
import 'package:blood_bridge/config/data/cubit/user_info/userinfo_cubit.dart';
import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    final user = UserinfoCubit.get(context).user!;
    bool switchval = user.notificationEnabled;
    return Scaffold(
      bottomNavigationBar: const SizedBox(
        height: 64,
      ),
      body: BlocProvider(
        create: (context) => NotificationToggleCubit(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 30,
                ),
                const Center(
                    child: Text(
                  "Profile",
                  style: TextStyle(
                      color: AppColors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w700),
                )),
                const SizedBox(
                  height: 30,
                ),
                Center(
                  child: Stack(
                    children: [
                      Container(
                        width: 141,
                        height: 141,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.white,
                          boxShadow: [
                            BoxShadow(
                                blurRadius: 4,
                                color: AppColors.black.withOpacity(0.2),
                                offset: const Offset(0, 4))
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                fit: BoxFit.contain,
                                image: user.gender != "Female"
                                    ? const AssetImage(
                                        "assets/main_svg/profilemale.jpg")
                                    : const AssetImage(
                                        "assets/main_svg/profile.jpg",
                                      ),
                              )),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Center(
                    child: Text(
                  user.fullName,
                  style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                )),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset("assets/main_svg/mi_location.svg"),
                    Text(
                      user.location,
                      style: TextStyle(
                          color: AppColors.black.withOpacity(0.5),
                          fontSize: 13,
                          fontWeight: FontWeight.w400),
                    )
                  ],
                ),
                const SizedBox(
                  height: 16,
                ),
                Center(
                  child: SizedBox(
                    height: 80,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        drop(user.bloodType, "Blood \nType"),
                        drop(user.livesSaved.toString(), "Lives \nSave"),
                        drop(
                            "${user.nextDonationDate.day}/${user.nextDonationDate.month}",
                            "Next \nDonation")
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 52,
                ),
                BlocConsumer<NotificationToggleCubit, NotificationToggleState>(
                  listener: (context, state) {
                    if (state is NotificationToggleError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.message)),
                      );
                    }
                  },
                  builder: (context, state) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Notification",
                          style: TextStyle(
                              color: AppColors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w500),
                        ),
                        Switch(
                          activeTrackColor: AppColors.primary,
                          activeColor: AppColors.white,
                          value: switchval,
                          onChanged: state is NotificationToggleLoading
                              ? null
                              : (value) async {
                                  await context
                                      .read<NotificationToggleCubit>()
                                      .toggleNotification(value);
                                  await UserinfoCubit.get(context).fetchUser();
                                },
                        )
                      ],
                    );
                  },
                ),
                const SizedBox(
                  height: 16,
                ),
                cardCard("Edit account", () {
                  Navigator.pushNamed(context, AppRoutes.edit);
                }),
                cardCard("Change password", () {
                  Navigator.pushNamed(context, AppRoutes.changepass);
                }),
                cardCard("History", () {
                  Navigator.pushNamed(context, AppRoutes.history);
                }),
                cardCard("Last donation", () {
                  Navigator.pushNamed(context, AppRoutes.lastdonation);
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget drop(String droptext, String text) {
    return Stack(children: [
      SizedBox(
        width: 150,
        child: Stack(
          children: [
            Container(
              margin: const EdgeInsets.all(12),
              width: 120,
              height: 62,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: AppColors.whiteGray),
              child: Row(
                children: [
                  const SizedBox(
                    width: 50,
                  ),
                  Center(
                      child: Text(
                    text,
                    style: const TextStyle(
                        color: AppColors.primary, fontWeight: FontWeight.w800),
                  )),
                ],
              ),
            ),
            Positioned(
              left: 0,
              child: SizedBox(
                width: 50,
                height: 75,
                child: Stack(
                  children: [
                    SizedBox(
                      height: 85,
                      width: 60,
                      child: SvgPicture.asset(
                        "assets/main_svg/profdrop.svg",
                        fit: BoxFit.contain,
                      ),
                    ),
                    Center(
                      child: Text(
                        droptext,
                        style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w800),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ]);
  }

  Widget cardCard(String text, dynamic ontap) {
    return Column(
      children: [
        Card(
          color: AppColors.white,
          elevation: 4,
          child: ListTile(
            shape: Border.all(
              style: BorderStyle.none,
            ),
            title: Text(text,
                style: const TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                )),
            trailing: Image.asset("assets/settings/arrow.png"),
            onTap: ontap,
          ),
        ),
        const SizedBox(
          height: 8,
        )
      ],
    );
  }
}
