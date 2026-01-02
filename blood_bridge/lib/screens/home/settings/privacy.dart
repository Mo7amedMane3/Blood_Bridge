import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

class Privacy extends StatelessWidget {
  Privacy({super.key});
  final Map<String, String> items = {
    "Header 1": "Effective Date: [12/12/2024]",
    "Body 1":
        'Blood Bridge ("we," "our," or "us") respects your privacy and is committed to protecting your personal information. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our Blood Bridge mobile application (the "App").',
    "Header 2": "1. Information We Collect",
    "Body 2": "1. 1.1 Personal Information",
    "Body 3":
        "We may collect personal information that you provide directly to us, including but not limited to:",
    "Body 4": " • Name",
    "Body 5": " • Contact details (email address, phone number)",
    "Body 6": " • Location information",
    "Body 7": " • Blood type and donation status)",
    "Body 8": " • 1.2 Non-Personal Information",
    "Body 9":
        "We may collect non-personal information automatically when you use the App, such as:",
    "Body 10": " • Device information (e.g., model, operating system)",
    "Body 11": " • Usage data (e.g., pages visited, time spent on the App)",
    "Body 12": " • Log data (e.g., IP address, access times)",
    "Header 3": "2. How We Use Your Information",
    "Body 13": "We use the collected information for the following purposes:",
    "Body 14": " • To connect blood donors with recipients",
    "Body 15":
        " • To send notifications and updates related to donations or requests",
    "Body 16": " • To improve and personalize the App experience",
    "Body 17": " • To ensure App security and functionality",
    "Body 18": " • To comply with legal and regulatory requirements",
    "Header 4": "3. Sharing Your Information",
    "Body 19":
        "We do not sell or rent your personal information to third parties. However, we may share your information with:",
    "Body 20":
        " • Authorized recipients and donors to facilitate blood  donation",
    "Body 21": " • Service providers who help us operate and maintain the App",
    "Body 22": " • Authorities if required by law",
    "Header 5": "4. Data Security",
    "Body 23":
        "We implement reasonable administrative, technical, and physical safeguards to protect your personal information. However, no method of transmission or storage is 100% secure, and we cannot guarantee absolute security.",
    "Header 6": "5. Your Choices",
    "Body 24":
        " • Access and Update: You can access and update your personal information through the App.",
    "Body 25":
        " • Opt-Out: You may opt-out of receiving promotional notifications by adjusting your App settings. ",
    "Body 26":
        " • Delete Your Account: You can request the deletion of your  account and associated data by contacting us at [BloodBridge@gmail.com].",
    "Header 7": "6. Children's Privacy",
    "Body 28":
        "Our App is not intended for children under the age of 13. We do not knowingly collect personal information from children. If we discover that a child has provided us with personal data, we will delete it immediately.",
    "Header 8": "7. Third-Party Links",
    "Body 29":
        "The App may contain links to third-party websites or services. We are not responsible for their privacy practices. We encourage you to review their policies before providing personal information. 8. Changes to This Privacy Policy",
    "Header 9": "8. Changes to This Privacy Policy",
    "Body 30":
        'We may update this Privacy Policy from time to time. We will notify you of any changes by posting the updated policy on the App and updating the "Effective Date." Your continued use of the App signifies your acceptance of the revised Privacy Policy.',
    "Header 10": "9. Contact Us",
    "Body 31":
        "If you have any questions or concerns about this Privacy Policy, please contact us at:[BloodBridge@gmail.com][010000000]",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: const AppAppbar(title: "Privacy & Policy"),
      floatingActionButton: const Chatbotbutton(),
      bottomNavigationBar: const SizedBox(
        height: 94,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: privacy(items: items),
        ),
      ),
    );
  }

  Widget privacy({required Map<String, String> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.entries
          .map((entry) => customtext(
                contant: entry.value,
                isheader: entry.key.startsWith("Header"),
              ))
          .toList(),
    );
  }

  Widget customtext({required String contant, required bool isheader}) {
    return Text(
      contant,
      style: TextStyle(
          fontSize: isheader ? 14 : 13,
          fontWeight: isheader ? FontWeight.w700 : FontWeight.w400,
          color: isheader ? AppColors.primary : AppColors.black),
    );
  }
}
