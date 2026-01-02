import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/app_textfield.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/components/validators.dart';
import 'package:blood_bridge/config/data/cubit/resetpassword/resetpassword_cubit.dart';
import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreatePassword extends StatelessWidget {
  CreatePassword({super.key, required this.email});
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final String email;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppbar(title: "Create new password"),
      body: BlocProvider(
        create: (context) => ResetpasswordCubit(),
        child: BlocConsumer<ResetpasswordCubit, ResetpasswordState>(
          listener: (context, state) {
            if (state is ResetpasswordSuccess) {
              showDialog(
                  context: context,
                  builder: (context) => CustomDialogCustom(
                        text: "Password changed succefuly",
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        iscancel: false,
                      ));
              Navigator.of(context).pushReplacementNamed(AppRoutes.singin);
            } else if (state is ResetpasswordFailure) {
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
            if (state is ResetpasswordLoading) {
              return const Center(child: Loading());
            }
            return Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 14,
                      ),
                      const SizedBox(
                        width: 365,
                        child: Text(
                          "Your new password must be unique from those previously used",
                          style: TextStyle(
                              color: AppColors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w400),
                        ),
                      ),
                      const SizedBox(
                        height: 41,
                      ),
                      AppTextfield(
                          validator: Validators.validatePassword,
                          controller: _passwordController,
                          ispassword: true,
                          hint: "New password",
                          icon: "assets/svg_textfield/password.svg"),
                      const SizedBox(
                        height: 15,
                      ),
                      AppTextfield(
                          ispassword: true,
                          controller: _confirmPasswordController,
                          validator: (value) =>
                              Validators.validateConfirmPassword(
                                  value, _passwordController.text),
                          hint: "Confirm password",
                          icon: "assets/svg_textfield/password.svg"),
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
                              overlayColor:
                                  WidgetStatePropertyAll(AppColors.primary)),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              context.read<ResetpasswordCubit>().resetpassword(
                                  email,
                                  _passwordController.text,
                                  _confirmPasswordController.text);
                            }
                          },
                          child: const Text(
                            "Reset Password",
                            style: TextStyle(
                                color: AppColors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
