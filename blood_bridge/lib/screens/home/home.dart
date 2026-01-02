import 'package:blood_bridge/components/app_donations.dart';
import 'package:blood_bridge/components/app_textfield.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/components/sidemenu.dart';
import 'package:blood_bridge/config/data/cubit/blood_reques/bloodreques_cubit.dart';
import 'package:blood_bridge/config/data/cubit/user_info/userinfo_cubit.dart';

import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late BloodRequestCubit request;
  final ScrollController _mainScrollController = ScrollController();

  @override
  void initState() {
    request = BloodRequestCubit.get(context);
    request.fetchRequests();
    super.initState();
  }

  @override
  void dispose() {
    _mainScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = UserinfoCubit.get(context).user!;

    return Scaffold(
        bottomNavigationBar: const SizedBox(
          height: 64,
        ),
        drawer: const Sidemenu(),
        extendBody: true,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          leading: Builder(builder: (context) {
            return IconButton(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: SvgPicture.asset("assets/main_svg/menu.svg"));
          }),
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(AppRoutes.notifications);
                },
                icon: SvgPicture.asset("assets/main_svg/notification.svg")),
            IconButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(AppRoutes.chat);
                },
                icon: SvgPicture.asset("assets/main_svg/chat.svg"))
          ],
        ),
        body: CustomScrollView(
          controller: _mainScrollController,
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // User greeting section
                    Row(
                      children: [
                        CircleAvatar(
                          child: user.gender != "Female"
                              ? Image.asset("assets/main_svg/userimagemale.png")
                              : Image.asset("assets/main_svg/userimg.png"),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hi ${user.fullName}!",
                              style: const TextStyle(
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16),
                            ),
                            Text("You are great life saver",
                                style: TextStyle(
                                    color: AppColors.black.withOpacity(0.5),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w300)),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 46,
                    ),

                    const AppTextfield(
                        hint: "Search",
                        icon: "assets/svg_textfield/search.svg"),
                    const SizedBox(
                      height: 32,
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: SizedBox(
                height: 210,
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildStatsCard(
                      title: "2000",
                      description: "user for\nBlood Bridge\napplication",
                      assetPath: "assets/main_svg/alluser.svg",
                    ),
                    const SizedBox(width: 16),
                    _buildStatsCard(
                      title: "2000",
                      description: "user available for donation",
                      assetPath: "assets/main_svg/online.svg",
                    ),
                    const SizedBox(width: 16),
                    _buildStatsCard(
                      title: "500",
                      description: "emergency cases were rescued",
                      assetPath: "assets/main_svg/achievement.svg",
                    ),
                  ],
                ),
              ),
            ),

            // Section title
            const SliverPadding(
              padding: EdgeInsets.only(left: 16, right: 16, top: 22, bottom: 5),
              sliver: SliverToBoxAdapter(
                child: Text(
                  "Recent Blood Donations :",
                  style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w700,
                      fontSize: 18),
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: StreamBuilder<BloodRequestState>(
                stream: request.stream,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return SliverToBoxAdapter(
                      child: Center(child: Text('Error: ${snapshot.error}')),
                    );
                  }

                  if (!snapshot.hasData) {
                    return const SliverToBoxAdapter(
                      child: Center(child: Loading()),
                    );
                  }

                  final state = snapshot.data!;

                  if (state is BloodRequestLoading) {
                    return const SliverToBoxAdapter(
                      child: Center(child: Loading()),
                    );
                  }

                  if (state is BloodRequestLoaded) {
                    final filteredRequests = state.requests
                        .where((req) => req.status == "Done")
                        .toList()
                      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

                    if (filteredRequests.isEmpty) {
                      return const SliverToBoxAdapter(
                          child: Center(
                              child: Text('There is no Donations for now ')));
                    }
                    return SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final reques = filteredRequests[index];
                          return AppDonations(
                              req: reques,
                              isurgent: reques.requestType != "Normal",
                              isDonationsDone: reques.status != "Pending",
                              bloodtype: reques.bloodType,
                              name: reques.user.fullName == user.fullName
                                  ? "You"
                                  : reques.user.fullName,
                              city: reques.user.location,
                              contant:
                                  "${reques.gender != "Female" ? "He" : "She"} asked for ${reques.quantity} ml of blood because ${reques.gender != "Female" ? "He" : "She"} ${reques.reason}",
                              image: reques.gender != "Female"
                                  ? "assets/main_svg/userimagemale.png"
                                  : "assets/main_svg/userimg.png");
                        },
                        childCount: filteredRequests.length,
                      ),
                    );
                  }

                  if (state is BloodRequestError) {
                    return SliverToBoxAdapter(
                      child: Center(child: Text(state.error)),
                    );
                  }

                  return const SliverToBoxAdapter(
                    child: Center(child: Text('Press button to load requests')),
                  );
                },
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(
                height: 74,
              ),
            ),
          ],
        ));
  }

  Widget _buildStatsCard({
    required String title,
    required String description,
    required String assetPath,
  }) {
    return Container(
      width: MediaQuery.of(context).size.width - 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.gray.withOpacity(0.3),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w800,
                      fontSize: 20),
                ),
                SizedBox(
                  width: 130,
                  child: Text(
                    textAlign: TextAlign.center,
                    description,
                    style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                        fontSize: 18),
                  ),
                )
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
                child: SvgPicture.asset(
              assetPath,
              fit: BoxFit.scaleDown,
            )),
          ],
        ),
      ),
    );
  }
}
