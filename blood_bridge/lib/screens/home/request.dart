import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Request extends StatelessWidget {
  const Request({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const SizedBox(
        height: 64,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 30,
              ),
              const Center(
                child: Text(
                  "Request",
                  style: TextStyle(
                      color: AppColors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              SvgPicture.asset("assets/request/requestimg.svg"),
              const SizedBox(
                height: 56,
              ),
              Container(
                height: 59,
                width: 343,
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.primary)),
                child: TextButton(
                  style: const ButtonStyle(
                      overlayColor: WidgetStatePropertyAll(AppColors.white)),
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes.regularRequest);
                  },
                  child: const Text(
                    "Regular Request",
                    style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 20,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              Container(
                height: 59,
                width: 343,
                decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.white)),
                child: TextButton(
                  style: const ButtonStyle(
                      overlayColor: WidgetStatePropertyAll(AppColors.primary)),
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes.urgentrequest);
                  },
                  child: const Text(
                    "Urgent Request",
                    style: TextStyle(
                        color: AppColors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
              const SizedBox(
                height: 35,
              ),
              GestureDetector(
                child: const Text(
                  "Show My Requests",
                  style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.primary),
                ),
                onTap: () {
                  Navigator.of(context).pushNamed(AppRoutes.myrequests);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
