import 'package:blood_bridge/components/app_textfield.dart';
import 'package:blood_bridge/components/post_item.dart';
import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Community extends StatefulWidget {
  const Community({super.key});

  @override
  State<Community> createState() => _CommunityState();
}

class _CommunityState extends State<Community> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const SizedBox(
        height: 64,
      ),
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: Builder(builder: (context) {
          return IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              icon: SvgPicture.asset("assets/main_svg/add-outline.svg"));
        }),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.of(context).pushNamed(AppRoutes.notifications);
              },
              icon: SvgPicture.asset("assets/main_svg/notification.svg")),
          IconButton(
              onPressed: () {
                Navigator.of(context).pushNamed(AppRoutes.chat);
              },
              icon: SvgPicture.asset("assets/main_svg/chat.svg"))
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: AppTextfield(
                hint: "Search person name",
                icon: "assets/svg_textfield/search.svg"),
          ),
          const SizedBox(
            height: 16,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 9,
              itemBuilder: (BuildContext context, int index) {
                return const PostItem(
                    image: "assets/main_svg/userimg.png",
                    name: "Ahmed Mohamed",
                    city: "Alexandria");
              },
            ),
          ),
        ],
      ),
    );
  }
}
