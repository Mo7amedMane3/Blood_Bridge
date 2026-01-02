import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

class Tips extends StatelessWidget {
  const Tips({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppbar(title: "Tips"),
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
              tpis(items: [
                "Before Donating Blood:",
                "1-Eat a Healthy Meal: Have a protein-rich meal 1-3 hours before donating to help maintain your energy levels.",
                "2-Stay Hydrated: Drink plenty of water before and after donating to keep yourself well-hydrated.",
                "3-Avoid Caffeine: Try to avoid caffeine before donating, as it can affect your blood pressure levels",
              ]),
              const SizedBox(
                height: 16,
              ),
              tpis(items: [
                "During Donation:",
                "1-Stay Relaxed: Keep calm and try to relax during the donation process to avoid dizziness.",
                "2-Inform the Medical Team: Let the medical team know if you have any allergies, feel dizzy, or experience discomfort.",
              ]),
              const SizedBox(
                height: 16,
              ),
              tpis(items: [
                "After Donating:",
                "1-Rest for a Few Minutes: Take some time to sit and relax after donating before leaving the donation area.",
                "2-Have a Light Snack: Enjoy a snack post-donation, preferably one rich in iron to help replenish what was lost.",
                "3-Avoid Intense Physical Activity: Refrain from heavy exercise or intense physical activity for a few hours after donating.",
              ]),
              const SizedBox(
                height: 16,
              ),
              tpis(items: [
                "For Those in Need of Blood:",
                "1-Check Blood Type Compatibility: Ensure that the donor’s blood type matches the patient’s for a safe transfusion.",
                "2-Reach Out Early: Try to arrange donations in advance to ensure blood is available when needed.",
                "3-Stay Calm in Emergencies: In urgent situations, use the app to connect with available donors nearby, and stay informed.",
              ])
            ],
          ),
        ),
      ),
    );
  }

  Widget tpis({required List<String> items}) {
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
