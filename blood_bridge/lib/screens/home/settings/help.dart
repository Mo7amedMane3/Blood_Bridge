import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

class Help extends StatelessWidget {
  const Help({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: const AppAppbar(title: "Help & Support"),
      floatingActionButton: const Chatbotbutton(),
      bottomNavigationBar: const SizedBox(
        height: 94,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: SvgPicture.asset("assets/settings/helpimg.svg")),
              const SizedBox(
                height: 24,
              ),
              Row(
                children: [
                  const Text(
                    "Before reaching out, check our ",
                    style: TextStyle(
                        color: AppColors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w500),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.faq);
                    },
                    child: const Text("FAQs",
                        style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.primary)),
                  ),
                ],
              ),
              const SizedBox(
                height: 40,
              ),
              const Text(
                "Need more help? ",
                style: TextStyle(
                    color: AppColors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w600),
              ),
              const Text(
                "Contact us directly",
                style: TextStyle(
                    color: AppColors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.w400),
              ),
              const SizedBox(
                height: 16,
              ),
              Container(
                height: 59,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.primary)),
                child: ListTile(
                  leading: SvgPicture.asset("assets/svg_textfield/mail.svg"),
                  title: Text(
                    "BloodBridge@gmail.com",
                    style: TextStyle(
                        color: AppColors.black.withOpacity(0.3),
                        fontSize: 11,
                        fontWeight: FontWeight.w500),
                  ),
                  onTap: () async {
                    final Uri emailUri = Uri(
                      scheme: 'mailto',
                      path: 'BloodBridge@gmail.com',
                    );

                    if (await canLaunchUrl(emailUri)) {
                      await launchUrl(emailUri);
                    }
                  },
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              Container(
                height: 59,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.primary)),
                child: ListTile(
                  leading: SvgPicture.asset("assets/svg_textfield/phone.svg"),
                  title: Text(
                    "010000000",
                    style: TextStyle(
                        color: AppColors.black.withOpacity(0.3),
                        fontSize: 11,
                        fontWeight: FontWeight.w500),
                  ),
                  onTap: () async {
                    final Uri phoneUri = Uri(scheme: 'tel', path: '010000000');
                    if (await canLaunchUrl(phoneUri)) {
                      await launchUrl(phoneUri);
                    }
                  },
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              const Text(
                "Community support",
                style: TextStyle(
                    color: AppColors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w600),
              ),
              const Text(
                maxLines: 1,
                "Join the Blood Bridge community to connect with other users:",
                style: TextStyle(
                    color: AppColors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.w400),
              ),
              const Text(
                maxLines: 1,
                " -Share tips and experiences with fellow donors and recipients.",
                style: TextStyle(
                    color: AppColors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.w400),
              ),
              const Text(
                maxLines: 1,
                " -Ask questions in the user forums.",
                style: TextStyle(
                    color: AppColors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
