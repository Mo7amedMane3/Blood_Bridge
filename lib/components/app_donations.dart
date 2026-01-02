import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/config/data/api/blood_request.dart';
import 'package:blood_bridge/config/data/api/chatapi.dart';
import 'package:blood_bridge/config/data/cubit/blood_reques/bloodreques_cubit.dart';

import 'package:blood_bridge/config/data/cubit/user_info/userinfo_cubit.dart';
import 'package:blood_bridge/config/data/models/blood_requests.dart';
import 'package:blood_bridge/screens/chat/user_chat.dart';
import 'package:blood_bridge/screens/donate/more_details.dart';

import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';

class AppDonations extends StatelessWidget {
  const AppDonations(
      {super.key,
      required this.isurgent,
      required this.isDonationsDone,
      required this.bloodtype,
      required this.name,
      required this.city,
      required this.contant,
      required this.image,
      this.donatepage = false,
      required this.req});
  final bool isurgent;
  final bool isDonationsDone;
  final String bloodtype;
  final String name;
  final String city;
  final String contant;
  final String image;
  final bool donatepage;
  final BloodRequestModel req;

  @override
  Widget build(BuildContext context) {
    final user = UserinfoCubit.get(context).user!;
    final chatservice = ChatService(currentUserId: user.userID.toString());
    return Stack(children: [
      Container(
        margin: const EdgeInsets.only(top: 25),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isurgent
                ? AppColors.secondary
                : AppColors.gray.withOpacity(0.3)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              horizontalTitleGap: 8,
              leading: CircleAvatar(child: Image.asset(image)),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                        color: AppColors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w500),
                  ),
                  Text(
                    city,
                    style: TextStyle(
                        color: AppColors.black.withOpacity(0.5),
                        fontSize: 10,
                        fontWeight: FontWeight.w300),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                contant,
                style: const TextStyle(
                    color: AppColors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.w400),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            isDonationsDone
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SvgPicture.asset("assets/main_svg/donationDone.svg")
                      ],
                    ),
                  )
                : donatepage
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              req.user.userID == user.userID
                                  ? Container(
                                      height: 35,
                                      width: 117,
                                      decoration: BoxDecoration(
                                          color: Colors.transparent,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                              color: AppColors.primary)),
                                      child: TextButton(
                                        style: const ButtonStyle(
                                            overlayColor:
                                                WidgetStatePropertyAll(
                                                    Colors.transparent)),
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return CustomDialogCustom(
                                                onPressed: () async {
                                                  try {
                                                    final success =
                                                        await BloodRequestApi()
                                                            .deleteBloodRequest(
                                                                req.requestId);

                                                    if (success) {
                                                      await BloodRequestCubit
                                                              .get(context)
                                                          .fetchRequests();
                                                      Navigator.pop(context);
                                                      showDialog(
                                                        context: context,
                                                        builder: (context) {
                                                          return CustomDialogCustom(
                                                            onPressed: () {
                                                              Navigator.pop(
                                                                  context);
                                                            },
                                                            text:
                                                                'Request canceled successfully',
                                                            iscancel: false,
                                                          );
                                                        },
                                                      );
                                                    }
                                                  } on Ex catch (e) {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                          content: Text(
                                                              e.toString())),
                                                    );
                                                  }
                                                },
                                                text:
                                                    "Are you sure you want to cancel the request?",
                                                iscancel: true,
                                                buttontext: "Sure",
                                              );
                                            },
                                          );
                                        },
                                        child: const Text(
                                          "Cancel",
                                          style: TextStyle(
                                              color: AppColors.primary,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                    )
                                  : Container(
                                      height: 35,
                                      width: 117,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: TextButton(
                                        style: const ButtonStyle(
                                            overlayColor:
                                                WidgetStatePropertyAll(
                                                    AppColors.primary)),
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) =>
                                                CustomDialogCustom(
                                              onPressed: () async {
                                                await chatservice.disconnect();
                                                await chatservice
                                                    .connectToSignalR();
                                                String? roomid =
                                                    await chatservice.startChat(
                                                  req.requestId.toString(),
                                                );
                                                print(roomid);

                                                Navigator.pop(context);
                                                Navigator.push(context,
                                                    MaterialPageRoute(
                                                  builder: (context) {
                                                    return ChatScreen(
                                                      req: req,
                                                      chatRoomId:
                                                          roomid.toString(),
                                                      chatService: chatservice,
                                                    );
                                                  },
                                                ));
                                              },
                                              text: "Before we begin,",
                                              text2:
                                                  "Are you ready to make a difference?",
                                              text3: "Even a small step today",
                                              text4: "Like donating blood",
                                              text5: "Can save a life.",
                                              buttontext: "Be a Hero",
                                            ),
                                          );
                                        },
                                        child: const Text(
                                          "Start Chat",
                                          style: TextStyle(
                                              color: AppColors.white,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                    ),
                            ],
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: GestureDetector(
                              child: const Text("More details",
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 13,
                                    decorationColor: AppColors.primary,
                                    decoration: TextDecoration.underline,
                                  )),
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          MoreDetails(req: req),
                                    ));
                              },
                            ),
                          ),
                        ],
                      )
                    : Center(
                        child: Container(
                          height: 32,
                          width: 150,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: TextButton(
                            style: const ButtonStyle(
                                overlayColor:
                                    WidgetStatePropertyAll(AppColors.primary)),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => CustomDialogCustom(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  iscancel: false,
                                  text: "🤔",
                                ),
                              );
                            },
                            child: const Text(
                              "Donate",
                              style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
            const SizedBox(
              height: 16,
            )
          ],
        ),
      ),
      Positioned(
          top: 0,
          right: 34,
          child: SizedBox(
              height: 50,
              width: 50,
              child: Stack(children: [
                SvgPicture.asset("assets/main_svg/blooddrop.svg"),
                Center(
                  child: Text(
                    bloodtype,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white),
                  ),
                )
              ])))
    ]);
  }
}
