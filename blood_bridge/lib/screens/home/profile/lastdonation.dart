import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

class Lastdonation extends StatelessWidget {
  const Lastdonation({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppAppbar(title: "Last donation"),
      extendBody: true,
      floatingActionButton: Chatbotbutton(),
      bottomNavigationBar: SizedBox(
        height: 94,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          ),
          Text("Loading")
        ],
      ),
    );
  }
}
