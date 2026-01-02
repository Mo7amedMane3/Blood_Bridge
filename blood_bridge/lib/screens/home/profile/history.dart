import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

class History extends StatelessWidget {
  const History({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: AppAppbar(title: "History"),
      extendBody: true,
      floatingActionButton: Chatbotbutton(),
      bottomNavigationBar: SizedBox(
        height: 94,
      ),
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: DefaultTabController(
            length: 2,
            child: Column(
              children: [
                TabBar(
                    indicatorWeight: 3,
                    unselectedLabelStyle: TextStyle(
                      color: AppColors.gray,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                    labelStyle: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorColor: AppColors.primary,
                    dividerColor: Colors.transparent,
                    tabs: [
                      Tab(text: "Donation Received"),
                      Tab(
                        text: "Donated",
                      ),
                    ]),
                Expanded(
                  child: TabBarView(children: [
                    Center(
                      child: Text("ops !!!"),
                    ),
                    Center(
                      child: Text("same ops 👌"),
                    ),
                  ]),
                )
              ],
            )),
      ),
    );
  }
}
