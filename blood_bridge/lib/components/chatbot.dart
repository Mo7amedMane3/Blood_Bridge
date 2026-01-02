import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Chatbotbutton extends StatelessWidget {
  const Chatbotbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
                blurRadius: 4, color: AppColors.black, offset: Offset(0, 4))
          ]),
      width: 50,
      child: IconButton(
        onPressed: () {
          showModalBottomSheet(
            useSafeArea: true,
            isScrollControlled: true,
            context: context,
            builder: (context) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: const Chatbotscreen(),
              );
            },
          );
        },
        icon: SvgPicture.asset(
          "assets/main_svg/chatbot.svg",
        ),
      ),
    );
  }
}

class Chatbotscreen extends StatelessWidget {
  const Chatbotscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10), topRight: Radius.circular(10)),
          color: AppColors.white),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10), topRight: Radius.circular(10)),
            ),
            height: 59,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  width: 22,
                ),
                const Spacer(),
                SizedBox(
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        "assets/main_svg/chatbot_small.svg",
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      const Text(
                        "Hemochat",
                        style: TextStyle(
                            color: AppColors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700),
                      )
                    ],
                  ),
                ),
                const Spacer(),
                IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: SvgPicture.asset("assets/main_svg/closeoutline.svg"))
              ],
            ),
          ),
          Flexible(
            child: SizedBox(
              height: 350,
              child: ListView(
                children: const [
                  SizedBox(
                    height: 200,
                  ),
                  Center(
                    child: Text("Data will come from server"),
                  )
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset("assets/main_svg/add.svg")),
                const SizedBox(
                  width: 5,
                ),
                Expanded(
                  child: Container(
                    width: 253,
                    height: 38,
                    decoration: BoxDecoration(
                        color: AppColors.gray,
                        borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: [
                        Expanded(
                            child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: TextFormField(
                              maxLines: 1,
                              decoration: const InputDecoration(
                                border: UnderlineInputBorder(
                                    borderSide: BorderSide.none),
                              )),
                        )),
                        IconButton(
                            onPressed: () {},
                            icon:
                                SvgPicture.asset("assets/main_svg/smile.svg")),
                      ],
                    ),
                  ),
                ),
                IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset("assets/main_svg/send.svg")),
              ],
            ),
          )
        ],
      ),
    );
  }
}
