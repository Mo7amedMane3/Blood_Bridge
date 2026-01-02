import 'package:blood_bridge/components/app_donations.dart';
import 'package:blood_bridge/components/loading.dart';

import 'package:blood_bridge/config/data/cubit/blood_reques/bloodreques_cubit.dart';
import 'package:blood_bridge/config/data/cubit/user_info/userinfo_cubit.dart';
import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

class Donate extends StatefulWidget {
  const Donate({super.key});

  @override
  State<Donate> createState() => _DonateState();
}

class _DonateState extends State<Donate> {
  late BloodRequestCubit request;

  @override
  void initState() {
    request = BloodRequestCubit.get(context);
    request.fetchRequests();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final user = UserinfoCubit.get(context).user!;

    return Scaffold(
      bottomNavigationBar: const SizedBox(height: 64),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 50),
                  const Center(
                    child: Text(
                      "Donate",
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "Charities and hospitals",
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: 120,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildHospitalCard("assets/labs/57357.png", () {
                          Navigator.of(context).pushNamed(AppRoutes.aboutus);
                        }),
                        _buildHospitalCard("assets/labs/cairo.png", () {}),
                        _buildHospitalCard("assets/labs/resala.png", () {}),
                        _buildHospitalCard("assets/labs/bank.png", () {}),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            StreamBuilder<BloodRequestState>(
              stream: request.stream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return SliverToBoxAdapter(
                    child: Center(child: Text('Error: ${snapshot.error}')),
                  );
                }

                if (!snapshot.hasData || snapshot.data is BloodRequestLoading) {
                  return const SliverToBoxAdapter(
                    child: Center(child: Loading()),
                  );
                }

                final state = snapshot.data!;

                if (state is BloodRequestLoaded) {
                  final filteredRequests = state.requests
                      .where((req) => req.status != "Done")
                      .toList();

                  if (filteredRequests.isEmpty) {
                    return const SliverToBoxAdapter(
                      child: Center(child: Text('No requests')),
                    );
                  }

                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final reques = filteredRequests[index];
                        return AppDonations(
                          req: reques,
                          donatepage: true,
                          isurgent: reques.requestType != "Normal",
                          isDonationsDone: reques.status != "Pending",
                          bloodtype: reques.bloodType,
                          name: reques.user.fullName == user.fullName
                              ? "You"
                              : reques.user.fullName,
                          city: reques.user.location,
                          contant:
                              "${reques.user.gender != "Female" ? "He" : "She"} asked for ${reques.quantity} ml of blood because ${reques.user.gender != "Female" ? "He" : "She"} ${reques.reason}",
                          image: reques.user.gender != "Female"
                              ? "assets/main_svg/userimagemale.png"
                              : "assets/main_svg/userimg.png",
                        );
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
          ],
        ),
      ),
    );
  }

  Widget _buildHospitalCard(String imagePath, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 113,
        child: Card(
          color: AppColors.white,
          elevation: 4,
          child: Image.asset(imagePath),
        ),
      ),
    );
  }
}
