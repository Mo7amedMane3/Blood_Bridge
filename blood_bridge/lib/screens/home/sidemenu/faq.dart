import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

class Faq extends StatelessWidget {
  const Faq({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppbar(title: "FAQs"),
      extendBody: true,
      floatingActionButton: const Chatbotbutton(),
      bottomNavigationBar: const SizedBox(
        height: 94,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              faq(items: [
                "1. What is Blood Bridge?",
                "Blood Bridge is an app designed to connect individuals who wish to donate blood with those in need. The app provides a secure and efficient way to find the required blood type and locate donors near the patient’s location.",
              ]),
              const SizedBox(height: 16),
              faq(items: [
                "2. How do I get started with the app?",
                "Simply download the app, create a profile, and choose whether you are a donor or in need of blood. Once registered, you can browse requests or sign up as a donor to receive alerts when blood is needed in your area.",
              ]),
              const SizedBox(height: 16),
              faq(items: [
                "3. Can I specify the blood type I want to donate or receive?",
                "Yes, you can specify the required blood type if you need blood, or indicate your own blood type if you’re a donor, which helps match you with the most compatible requests.",
              ]),
              const SizedBox(height: 16),
              faq(items: [
                "4. Are donors verified to ensure safety?",
                "The app provides clear guidelines for safe donation practices, but it’s always recommended for donors and recipients to go to certified medical facilities for blood transfusions under professional supervision.",
              ]),
              const SizedBox(height: 16),
              faq(items: [
                "5. Is donating blood through the app free?",
                "Yes, Blood Bridge relies on community collaboration and solidarity. Blood donation through the app is entirely free.",
              ]),
              const SizedBox(height: 16),
              faq(items: [
                "6. Are there specific requirements for donating blood?",
                "Yes, donors should generally be in good health, between 18 and 60 years old, and weigh at least 50 kg (110 lbs). It’s also recommended to check local donation requirements or consult with a medical professional to confirm eligibility.",
              ]),
              const SizedBox(height: 16),
              faq(items: [
                "7. Can I cancel my donation request or manage alerts?",
                "Yes, you can cancel a donation request anytime, and you can also adjust alert settings to receive notifications only in emergencies or by blood type.",
              ])
            ],
          ),
        ),
      ),
    );
  }

  Widget faq({required List<String> items}) {
    return Card(
      color: AppColors.whiteGray,
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .asMap()
            .entries
            .map((index) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: customtext(
                    contant: index.value,
                    isheader: index.key == 0,
                  ),
                ))
            .toList(),
      ),
    );
  }

  Widget customtext({required String contant, required bool isheader}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        contant,
        style: TextStyle(
            fontSize: isheader ? 16 : 14,
            fontWeight: isheader ? FontWeight.w700 : FontWeight.w400,
            color: isheader ? AppColors.primary : AppColors.black),
      ),
    );
  }
}
