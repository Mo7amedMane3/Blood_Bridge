import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/app_textfield.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/components/drop_down_items.dart';
import 'package:blood_bridge/components/drop_down_menu.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/components/validators.dart';
import 'package:blood_bridge/config/data/cubit/edit_user/edit_user_cubit.dart';
import 'package:blood_bridge/config/data/models/edit_info_model.dart';

import 'package:blood_bridge/config/routes/app_routes.dart';

import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../config/data/cubit/user_info/userinfo_cubit.dart';

class Edit extends StatefulWidget {
  const Edit({super.key});

  @override
  State<Edit> createState() => _EditState();
}

class _EditState extends State<Edit> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _fullname;
  late TextEditingController _mobile;
  late TextEditingController _email;
  String? selectedlocation;

  @override
  Widget build(BuildContext context) {
    final user = UserinfoCubit.get(context).user!;
    _fullname = TextEditingController(text: user.fullName);
    _mobile = TextEditingController(text: user.mobile);
    _email = TextEditingController(text: user.email);
    return Scaffold(
      appBar: const AppAppbar(title: "Edit account"),
      extendBody: true,
      floatingActionButton: const Chatbotbutton(),
      bottomNavigationBar: const SizedBox(
        height: 94,
      ),
      body: BlocProvider(
        create: (context) => EditUserCubit(),
        child: BlocConsumer<EditUserCubit, EditUserState>(
          listener: (context, state) {
            if (state is EditUserSuccess) {
              Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.main,
                (route) => false,
              );
            } else if (state is EditUserFailure) {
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
            if (state is EditUserLoading) {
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
                  child: Padding(
                    padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.top),
                    child: Column(
                      children: [
                        AppTextfield(
                          controller: _fullname,
                          validator: Validators.validateFullName,
                          hint: "Full name",
                          icon: "assets/svg_textfield/name.svg",
                        ),
                        const SizedBox(height: 16),
                        AppTextfield(
                          controller: _mobile,
                          validator: Validators.validateMobile,
                          hint: "Mobile",
                          icon: "assets/svg_textfield/phone.svg",
                        ),
                        const SizedBox(height: 16),
                        CustomDropdownMenu(
                            hint: "Location",
                            icon: "assets/svg_textfield/location.svg",
                            validator: Validators.validateLocation,
                            items: DropdownItems.citiesOnFind,
                            value: selectedlocation ?? user.location,
                            onChanged: (value) {
                              setState(() {
                                selectedlocation = value;
                              });
                            }),
                        const SizedBox(height: 16),
                        AppTextfield(
                          controller: _email,
                          validator: Validators.validateEmail,
                          hint: "E-mail",
                          icon: "assets/svg_textfield/mail.svg",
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
                                final model = EditInfoModel(
                                    email: _email.text,
                                    fullName: _fullname.text,
                                    location:
                                        selectedlocation.toString() == "null"
                                            ? user.location
                                            : selectedlocation.toString(),
                                    mobile: _mobile.text);
                                context
                                    .read<EditUserCubit>()
                                    .updateUserInfo(model);
                              }
                            },
                            child: const Text(
                              "Save",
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
              ),
            );
          },
        ),
      ),
    );
  }
}
