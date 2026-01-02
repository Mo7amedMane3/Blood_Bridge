import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Regscreen extends StatelessWidget {
  const Regscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 40,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 45, right: 45),
                child: SizedBox(
                    height: 350,
                    width: 350,
                    child: SvgPicture.asset("assets/regscreen/reg.svg")),
              ),
              const SizedBox(
                height: 31,
              ),
              const Text(
                "BLOOD BRIDGE",
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w400,
                    color: AppColors.primary,
                    fontFamily: "Lalezar"),
              ),
              const Spacer(),
              Container(
                height: 59,
                width: 343,
                decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10)),
                child: TextButton(
                  style: const ButtonStyle(
                      overlayColor: WidgetStatePropertyAll(AppColors.primary)),
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes.singin);
                  },
                  child: const Text(
                    "Sign in",
                    style: TextStyle(
                        color: AppColors.white,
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
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.primary)),
                child: TextButton(
                  style: const ButtonStyle(
                      overlayColor: WidgetStatePropertyAll(AppColors.white)),
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes.singup);
                  },
                  child: const Text(
                    "Sign Up",
                    style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 20,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
              const Expanded(
                child: SizedBox(
                  height: 89,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
