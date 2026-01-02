import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/config/data/cubit/SendVerificationCode/send_verification_code_cubit.dart';
import 'package:blood_bridge/config/data/cubit/verificationCode/verification_code_cubit.dart';
import 'package:blood_bridge/screens/signin_singup/forget_password/create_password.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';

class Verfication extends StatefulWidget {
  const Verfication({super.key, required this.email});
  final String email;
  @override
  State<Verfication> createState() => _VerficationState();
}

class _VerficationState extends State<Verfication> {
  String? code;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const AppAppbar(title: "Verfication"),
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => VerificationCodeCubit(),
          ),
          BlocProvider(
            create: (context) => SendVerificationCodeCubit(),
          )
        ],
        child: BlocConsumer<VerificationCodeCubit, VerificationCodeState>(
          listener: (context, state) {
            if (state is VerificationSuccess) {
              Navigator.of(context).pushReplacement(MaterialPageRoute(
                builder: (context) => CreatePassword(
                  email: widget.email,
                ),
              ));
              showDialog(
                  context: context,
                  builder: (context) => CustomDialogCustom(
                        text: "Done",
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        iscancel: false,
                      ));
            } else if (state is VerificationCodeFailure) {
              showDialog(
                  context: context,
                  builder: (context) => CustomDialogCustom(
                        text: state.error,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        iscancel: false,
                      ));
            }
          },
          builder: (context, state) {
            if (state is VerificationCodeLoading) {
              return const Center(child: Loading());
            }
            return Container(
              margin: const EdgeInsets.only(left: 25, right: 25),
              alignment: Alignment.center,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 25,
                    ),
                    const SizedBox(
                      width: 285,
                      child: Text(
                        textAlign: TextAlign.center,
                        "Please enter the verification code we just sent on your email address",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.black),
                      ),
                    ),
                    const SizedBox(
                      height: 56,
                    ),
                    Pinput(
                      defaultPinTheme: PinTheme(
                          height: 64,
                          width: 64,
                          decoration: BoxDecoration(
                              border: Border.all(color: AppColors.black),
                              borderRadius: BorderRadius.circular(10))),
                      length: 5,
                      showCursor: true,
                      onCompleted: (value) {
                        setState(() {
                          code = value;
                        });
                      },
                    ),
                    const SizedBox(
                      height: 112,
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
                            overlayColor:
                                WidgetStatePropertyAll(AppColors.primary)),
                        onPressed: () {
                          context.read<SendVerificationCodeCubit>().dispose();
                          context
                              .read<VerificationCodeCubit>()
                              .sendVerificationCode(
                                  widget.email, code.toString());
                        },
                        child: const Text(
                          "Verify",
                          style: TextStyle(
                              color: AppColors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w400),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 13,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don’t received code? ",
                          style: TextStyle(
                              color: AppColors.black.withOpacity(0.3)),
                        ),
                        BlocConsumer<SendVerificationCodeCubit,
                            SendVerificationCodeState>(
                          listener: (context, state) {
                            if (state is SendVerificationCodeSuccess) {
                              showDialog(
                                  context: context,
                                  builder: (context) => CustomDialogCustom(
                                        text:
                                            "Verification code sent successfully!",
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        iscancel: false,
                                      ));
                            } else if (state is SendVerificationCodeFailure) {
                              showDialog(
                                  context: context,
                                  builder: (context) => CustomDialogCustom(
                                        text: state.error,
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        iscancel: false,
                                      ));
                            }
                          },
                          builder: (context, state) {
                            if (state is SendVerificationCodeLoading) {
                              return SizedBox(
                                width: 30,
                                child: Center(
                                  child: Text(
                                    state.remainingTime.toString(),
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.primary.withOpacity(0.5),
                                    ),
                                  ),
                                ),
                              );
                            } else {
                              return GestureDetector(
                                onTap: () {
                                  context
                                      .read<SendVerificationCodeCubit>()
                                      .startCooldown();
                                  context
                                      .read<SendVerificationCodeCubit>()
                                      .sendVerificationCode(widget.email);
                                },
                                child: const Text(
                                  "Resend",
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.primary,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.primary),
                                ),
                              );
                            }
                          },
                        )
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
