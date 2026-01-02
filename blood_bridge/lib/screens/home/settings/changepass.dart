import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/app_textfield.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/components/validators.dart';
import 'package:blood_bridge/config/data/cubit/change_password/change_password_cubit.dart';
import 'package:blood_bridge/config/data/models/changepass_model.dart';
import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Changepass extends StatefulWidget {
  const Changepass({super.key});

  @override
  State<Changepass> createState() => _ChangepassState();
}

class _ChangepassState extends State<Changepass> {
  final _formKey = GlobalKey<FormState>();
  final _oldController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppbar(title: "Edit account"),
      extendBody: true,
      floatingActionButton: const Chatbotbutton(),
      bottomNavigationBar: const SizedBox(
        height: 94,
      ),
      body: BlocProvider(
        create: (context) => ChangePasswordCubit(),
        child: BlocConsumer<ChangePasswordCubit, ChangePasswordState>(
          listener: (context, state) {
            if (state is ChangePasswordSuccess) {
              Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.main,
                (route) => false,
              );
            } else if (state is ChangePasswordFailure) {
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
            if (state is ChangePasswordLoading) {
              return Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  color: AppColors.white,
                  child: const Center(child: Loading()));
            }
            return Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                    child: Column(
                  children: [
                    AppTextfield(
                      ispassword: true,
                      validator: Validators.validatePassword,
                      controller: _oldController,
                      hint: "Old- Password",
                      icon: "assets/svg_textfield/password.svg",
                    ),
                    const SizedBox(height: 16),
                    AppTextfield(
                      ispassword: true,
                      controller: _newController,
                      validator: Validators.validatePassword,
                      hint: "New password",
                      icon: "assets/svg_textfield/password.svg",
                    ),
                    const SizedBox(height: 16),
                    AppTextfield(
                      validator: (value) => Validators.validateConfirmPassword(
                          value, _newController.text),
                      ispassword: true,
                      controller: _confirmController,
                      hint: "Confirm password",
                      icon: "assets/svg_textfield/password.svg",
                    ),
                    const SizedBox(height: 40),
                    Container(
                      height: 59,
                      width: 343,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.white),
                      ),
                      child: TextButton(
                        style: const ButtonStyle(
                          overlayColor:
                              WidgetStatePropertyAll(AppColors.primary),
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final model = ChangePasswordModel(
                                confirmPassword: _confirmController.text,
                                newPassword: _newController.text,
                                oldPassword: _oldController.text);
                            context
                                .read<ChangePasswordCubit>()
                                .changePassword(model);
                          }
                        },
                        child: const Text(
                          "Change Password",
                          style: TextStyle(
                              color: AppColors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w400),
                        ),
                      ),
                    ),
                  ],
                )),
              ),
            );
          },
        ),
      ),
    );
  }
}
