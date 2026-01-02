import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/components/myrequest_item.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

class Myrequests extends StatefulWidget {
  const Myrequests({super.key});

  @override
  State<Myrequests> createState() => _MyrequestsState();
}

class _MyrequestsState extends State<Myrequests> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
        extendBody: true,
        appBar: AppAppbar(title: "My Requests"),
        floatingActionButton: Chatbotbutton(),
        bottomNavigationBar: SizedBox(
          height: 94,
        ),
        body: Padding(
          padding: EdgeInsets.all(8.0),
          child: DefaultTabController(
              length: 3,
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
                        Tab(text: "All"),
                        Tab(
                          text: "Approved",
                        ),
                        Tab(
                          text: "Waiting",
                        ),
                      ]),
                  Expanded(
                    child: TabBarView(children: [
                      MyrequestItem(
                        isall: true,
                      ),
                      MyrequestItem(
                        isapproved: true,
                      ),
                      MyrequestItem(
                        iswaiting: true,
                      ),
                    ]),
                  )
                ],
              )),
        ));
  }
}
