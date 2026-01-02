import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

class Done extends StatelessWidget {
  const Done({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 48,
              ),
              SizedBox(
                  height: 300,
                  width: 300,
                  child: Image.asset("assets/regscreen/done.png")),
              const SizedBox(
                height: 32,
              ),
              const Text(
                "Congratulations",
                style: TextStyle(
                    color: AppColors.black,
                    fontWeight: FontWeight.w900,
                    fontSize: 24),
              ),
              const SizedBox(
                height: 24,
              ),
              const SizedBox(
                width: 372,
                child: Text(
                  textAlign: TextAlign.center,
                  "Your registration is successful, Your account has been created",
                  style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16),
                ),
              ),
              const SizedBox(
                height: 88,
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
                    Navigator.of(context)
                        .pushReplacementNamed(AppRoutes.singin);
                  },
                  child: const Text(
                    "Get Started Now",
                    style: TextStyle(
                        color: AppColors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
