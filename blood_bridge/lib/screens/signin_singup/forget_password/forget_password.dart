import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/app_textfield.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/components/validators.dart';
import 'package:blood_bridge/config/data/cubit/SendVerificationCode/send_verification_code_cubit.dart';

import 'package:blood_bridge/screens/signin_singup/forget_password/verfication.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppbar(title: ""),
      body: BlocProvider(
        create: (context) => SendVerificationCodeCubit(),
        child:
            BlocConsumer<SendVerificationCodeCubit, SendVerificationCodeState>(
                listener: (context, state) {
          if (state is SendVerificationCodeSuccess) {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => Verfication(email: _emailController.text),
            ));
            showDialog(
                context: context,
                builder: (context) => CustomDialogCustom(
                      text: "Verification code sent successfully!",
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
        }, builder: (context, state) {
          if (state is Preloadigstate) {
            return const Center(child: Loading());
          }
          return Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Container(
                  height: 650,
                  padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 30,
                      ),
                      Center(
                          child: SvgPicture.asset(
                              "assets/regscreen/passpage.svg")),
                      const SizedBox(
                        height: 56,
                      ),
                      const Text(
                        "Forget Password?",
                        style: TextStyle(
                            color: AppColors.black,
                            fontSize: 24,
                            fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(
                        width: 332,
                        child: Text(
                          "Please enter your email address linked with your account",
                          style: TextStyle(
                              color: AppColors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w400),
                        ),
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      AppTextfield(
                          validator: Validators.validateEmail,
                          controller: _emailController,
                          hint: "E-mail",
                          icon: "assets/svg_textfield/mail.svg"),
                      MediaQuery.of(context).size.height > 800
                          ? const Expanded(
                              child: SizedBox(
                                height: 96,
                              ),
                            )
                          : const SizedBox(
                              height: 24,
                            ),
                      Center(
                        child: Container(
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
                              final email = _emailController.text;
                              if (_formKey.currentState!.validate()) {
                                context
                                    .read<SendVerificationCodeCubit>()
                                    .sendVerificationCode(email);
                              }
                            },
                            child: const Text(
                              "Send A Code",
                              style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
