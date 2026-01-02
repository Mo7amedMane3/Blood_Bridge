import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/config/data/cubit/blood_reques/bloodreques_cubit.dart';
import 'package:blood_bridge/config/data/cubit/user_info/userinfo_cubit.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class MyrequestItem extends StatefulWidget {
  const MyrequestItem(
      {super.key,
      this.isapproved = false,
      this.iswaiting = false,
      this.isall = false});
  final bool isapproved;
  final bool iswaiting;
  final bool isall;
  @override
  State<MyrequestItem> createState() => _MyrequestItemState();
}

class _MyrequestItemState extends State<MyrequestItem> {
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
      body: StreamBuilder<BloodRequestState>(
        stream: request.stream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error.toString()}'));
          }

          if (!snapshot.hasData || snapshot.data is BloodRequestLoading) {
            return const Center(child: Loading());
          }

          final state = snapshot.data!;

          if (state is BloodRequestLoaded) {
            late dynamic filteredRequests;
            if (widget.isall == true &&
                widget.isapproved == false &&
                widget.iswaiting == false) {
              filteredRequests = state.requests
                  .where((req) => req.user.userID == user.userID)
                  .toList();
            } else if (widget.isall == false &&
                widget.isapproved == true &&
                widget.iswaiting == false) {
              filteredRequests = state.requests
                  .where((req) =>
                      req.user.userID == user.userID && req.status != "Pending")
                  .toList();
            } else if (widget.isall == false &&
                widget.isapproved == false &&
                widget.iswaiting == true) {
              filteredRequests = state.requests
                  .where((req) =>
                      req.user.userID == user.userID && req.status == "Pending")
                  .toList();
            }
            if (filteredRequests.isEmpty) {
              return const Center(child: Text('No requests'));
            }

            return ListView.builder(
              itemCount: filteredRequests.length,
              itemBuilder: (context, index) {
                final request = filteredRequests[index];
                return Item(
                  bloodtype: request.bloodType,
                  date: _formatDate(request.createdAt),
                  isdone: request.status != "Pending",
                  patient: request.patientName == user.fullName
                      ? "You"
                      : request.patientName,
                );
              },
            );
          }

          if (state is BloodRequestError) {
            return Center(child: Text(state.error));
          }

          return const Center(child: Text('No requests available'));
        },
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return "No date";
    return DateFormat('MMM dd, yyyy – hh:mm a').format(date);
  }
}

class Item extends StatelessWidget {
  const Item(
      {super.key,
      this.isdone = false,
      this.date = "",
      this.location = "",
      this.bloodtype = "",
      this.donor = "",
      this.patient = ""});
  final bool isdone;
  final String date;
  final String location;
  final String bloodtype;
  final String donor;
  final String patient;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Card(
        color: AppColors.whiteGray,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Stack(children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                date != "" ? item("Data :", date) : const SizedBox(),
                location != ""
                    ? item("Location :", location)
                    : const SizedBox(),
                bloodtype != ""
                    ? item("Blood type :", bloodtype)
                    : const SizedBox(),
                donor != "" ? item("Donor :", donor) : const SizedBox(),
                patient != "" ? item("Patient :", patient) : const SizedBox(),
              ],
            ),
            isdone
                ? Positioned(
                    right: 0,
                    bottom: 0,
                    child: SvgPicture.asset("assets/myrequest/done.svg"))
                : const Positioned(
                    right: 0,
                    bottom: 0,
                    child: Text(
                      "Wating...",
                      style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.w700),
                    ),
                  )
          ]),
        ),
      ),
    );
  }

  Widget item(String ftext, String stext) {
    return Row(
      children: [
        Text(
          ftext,
          style: const TextStyle(
              color: AppColors.black,
              fontSize: 14,
              fontWeight: FontWeight.w700),
        ),
        const SizedBox(
          width: 15,
        ),
        Text(
          stext,
          style: TextStyle(
              color: AppColors.black.withOpacity(0.6),
              fontSize: 12,
              fontWeight: FontWeight.w400),
        ),
      ],
    );
  }
}
