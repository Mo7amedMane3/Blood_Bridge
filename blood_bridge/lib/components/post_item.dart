import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PostItem extends StatelessWidget {
  const PostItem(
      {super.key, required this.image, required this.name, required this.city});
  final String image;
  final String name;
  final String city;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      child: Column(
        children: [
          ListTile(
            horizontalTitleGap: 8,
            leading: CircleAvatar(child: Image.asset(image)),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w500),
                ),
                Text(
                  city,
                  style: TextStyle(
                      color: AppColors.black.withOpacity(0.5),
                      fontSize: 10,
                      fontWeight: FontWeight.w300),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 8, left: 16, right: 16),
            child: Text(
              "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s",
              style: TextStyle(
                  color: AppColors.black,
                  fontSize: 13,
                  fontWeight: FontWeight.w400),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Image.asset("assets/main_svg/test.png"),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "6 comments",
                  style: TextStyle(
                      color: AppColors.black.withOpacity(0.5),
                      fontSize: 10,
                      fontWeight: FontWeight.w400),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                        onPressed: () {},
                        icon: SvgPicture.asset("assets/main_svg/comment.svg")),
                    IconButton(
                        onPressed: () {},
                        icon: SvgPicture.asset("assets/main_svg/love.svg")),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
