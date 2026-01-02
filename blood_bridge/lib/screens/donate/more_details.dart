import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/config/data/api/chatapi.dart';
import 'package:blood_bridge/config/data/cubit/user_info/userinfo_cubit.dart';
import 'package:blood_bridge/config/data/models/blood_requests.dart';
import 'package:blood_bridge/config/data/models/notification_data.dart';
import 'package:blood_bridge/screens/chat/user_chat.dart';
import 'package:blood_bridge/screens/home/main.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class MoreDetails extends StatelessWidget {
  const MoreDetails({super.key, this.req, this.nData});
  final BloodRequestModel? req;
  final NotificationData? nData;

  @override
  Widget build(BuildContext context) {
    final user = UserinfoCubit.get(context).user!;
    final chatservice = ChatService(currentUserId: user.userID.toString());
    return Scaffold(
      appBar: const AppAppbar(title: "Blood request"),
      bottomNavigationBar: const SizedBox(
        height: 74,
      ),
      floatingActionButton: const Chatbotbutton(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: (req?.user.gender ?? nData!.userGender) != "Female"
                          ? const AssetImage("assets/main_svg/profilemale.jpg")
                          : const AssetImage(
                              "assets/main_svg/profile.jpg",
                            ),
                    )),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Center(
                child: Text(
              req?.user.fullName ?? nData!.userFullName,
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
                  req?.user.location ?? nData!.userLocation,
                  style: TextStyle(
                      color: AppColors.black.withOpacity(0.5),
                      fontSize: 13,
                      fontWeight: FontWeight.w400),
                )
              ],
            ),
            const SizedBox(
              height: 40,
            ),
            Card(
              elevation: 4,
              color: AppColors.whiteGray,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    item("Patient Name :",
                        req?.patientName ?? nData!.patientName),
                    item("Blood type :", req?.bloodType ?? nData!.bloodType),
                    item("Age :", req?.age.toString() ?? nData!.age.toString()),
                    item("Gender : ", req?.gender ?? nData!.gender),
                    item("Mobile : ", req?.user.mobile ?? nData!.userMobile),
                    item("Amount : ",
                        "${req?.quantity.toString() ?? nData!.quantity} ml"),
                    item("Condition : ", req?.reason ?? nData!.reason),
                    item("Location : ", req?.location ?? nData!.location),
                    item("Hospital : ", req?.hospital ?? nData!.hospital),
                    item(
                        "Appointment : ",
                        DateFormat('yyyy-MM-dd')
                            .format(req?.appointment ?? nData!.appointment)),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 50,
            ),
            user.userID != req?.user.userID
                ? Container(
                    height: 50,
                    width: MediaQuery.of(context).size.width,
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
                            onPressed: () async {
                              await chatservice.disconnect();
                              await chatservice.connectToSignalR();
                              String? roomid = await chatservice.startChat(
                                req?.requestId.toString() ??
                                    nData!.requestId.toString(),
                              );
                              print(roomid);

                              Navigator.pop(context);
                              roomid != null
                                  ? Navigator.push(context, MaterialPageRoute(
                                      builder: (context) {
                                        return ChatScreen(
                                          req: req,
                                          chatRoomId: roomid.toString(),
                                          chatService: chatservice,
                                        );
                                      },
                                    ))
                                  : showDialog(
                                      context: context,
                                      builder: (context) {
                                        return CustomDialogCustom(
                                            iscancel: false,
                                            onPressed: () {
                                              Navigator.push(context,
                                                  MaterialPageRoute(
                                                builder: (context) {
                                                  return Main(
                                                    idonation: true,
                                                  );
                                                },
                                              ));
                                            },
                                            text: "Request Was deleted");
                                      },
                                    );
                            },
                            text: "Before we begin,",
                            text2: "Are you ready to make a difference?",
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
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  )
                : SizedBox(),
          ],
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
