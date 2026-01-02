import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

class Aboutus extends StatelessWidget {
  const Aboutus({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: const AppAppbar(title: "About Us"),
      floatingActionButton: const Chatbotbutton(),
      bottomNavigationBar: const SizedBox(
        height: 94,
      ),
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 14,
              ),
              const Center(
                child: Text(
                  "BLOOD BRIDGE",
                  style: TextStyle(
                      fontFamily: "Lalezar",
                      fontSize: 28,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary),
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              customtext(
                contant:
                    "is a platform dedicated to connecting blood donors with those in need of blood transfusions, helping save lives and improve patient well-being. Founded with a belief in the importance of blood donation as a way to foster human solidarity and support communities, our platform streamlines communication between donors and recipients safely and quickly. Through advanced technology, Blood Bridge allows users to search for compatible blood types in their area and provides accurate, reliable information.",
              ),
              const SizedBox(
                height: 76,
              ),
              customtext(
                isheader: true,
                contant: "Our Vision",
              ),
              const SizedBox(
                height: 16,
              ),
              customtext(
                contant:
                    "To be the bridge that connects life and hope, contributing to a community aware of the importance of blood donation and dedicated to achieving self-sufficiency.",
              ),
              const SizedBox(
                height: 32,
              ),
              customtext(
                isheader: true,
                contant: "Our Mission",
              ),
              const SizedBox(
                height: 16,
              ),
              customtext(
                contant:
                    "To facilitate blood donation and provide critical support to those in need, ensuring the highest standards of quality and efficiency in accessing information.",
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget customtext({required String contant, bool? isheader}) {
    return Text(
      contant,
      style: TextStyle(
          fontSize: isheader ?? false ? 16 : 14,
          fontWeight: isheader ?? false ? FontWeight.w700 : FontWeight.w400,
          color: isheader ?? false ? AppColors.primary : AppColors.black),
    );
  }
}
