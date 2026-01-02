import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';

class CustomDialogCustom extends StatelessWidget {
  const CustomDialogCustom(
      {super.key,
      required this.onPressed,
      required this.text,
      this.buttontext = "OK",
      this.iscancel = true,
      this.text2,
      this.text3,
      this.text4,
      this.text5});
  final VoidCallback onPressed;
  final String text;
  final String? text2;
  final String? text3;
  final String? text4;
  final String? text5;
  final String buttontext;
  final bool iscancel;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.white, borderRadius: BorderRadius.circular(10)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 16,
              width: MediaQuery.of(context).size.width,
            ),
            Text(
              textAlign: TextAlign.center,
              text,
              style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w500),
            ),
            text2 != null
                ? Text(
                    textAlign: TextAlign.center,
                    text2!,
                    style: const TextStyle(
                        color: AppColors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  )
                : SizedBox(),
            text3 != null
                ? Text(
                    textAlign: TextAlign.center,
                    text3!,
                    style: const TextStyle(
                        color: AppColors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  )
                : SizedBox(),
            text4 != null
                ? Text(
                    textAlign: TextAlign.center,
                    text4!,
                    style: const TextStyle(
                        color: AppColors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w800),
                  )
                : SizedBox(),
            text5 != null
                ? Text(
                    textAlign: TextAlign.center,
                    text5!,
                    style: const TextStyle(
                        color: AppColors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  )
                : SizedBox(),
            const SizedBox(
              height: 42,
            ),
            iscancel
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        height: 40,
                        width: 110,
                        decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.primary)),
                        child: TextButton(
                          style: const ButtonStyle(
                              overlayColor:
                                  WidgetStatePropertyAll(AppColors.white)),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text(
                            "Cancel",
                            style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 15,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                      ),
                      Container(
                        height: 40,
                        width: 110,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextButton(
                          style: const ButtonStyle(
                              overlayColor:
                                  WidgetStatePropertyAll(AppColors.primary)),
                          onPressed: onPressed,
                          child: Text(
                            buttontext,
                            style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                      )
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        height: 40,
                        width: 110,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextButton(
                          style: const ButtonStyle(
                              overlayColor:
                                  WidgetStatePropertyAll(AppColors.primary)),
                          onPressed: onPressed,
                          child: Text(
                            buttontext,
                            style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                      )
                    ],
                  ),
            const SizedBox(
              height: 24,
            ),
          ],
        ),
      ),
    );
  }
}
