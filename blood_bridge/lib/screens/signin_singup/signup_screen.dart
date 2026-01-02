import 'package:blood_bridge/components/app_textfield.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/components/drop_down_items.dart';
import 'package:blood_bridge/components/drop_down_menu.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/components/validators.dart';

import 'package:blood_bridge/config/data/cubit/sign_up_cubit/sign_up_cubit.dart';
import 'package:blood_bridge/config/data/models/sign_up_model.dart';
import 'package:blood_bridge/config/routes/app_routes.dart';

import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();

  final _lastdonationController = TextEditingController();
  final _dateofbirthController = TextEditingController();
  final _mobileController = TextEditingController();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String? selectedGender;
  String? selectedlocation;
  String? selectedBloodtype;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: BlocProvider(
        create: (context) => SignUpCubit(),
        child: BlocConsumer<SignUpCubit, SignUpState>(
          listener: (context, state) {
            if (state is SignUpSuccess) {
              Navigator.pushReplacementNamed(context, AppRoutes.done);
            } else if (state is SignUpFailure) {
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
            if (state is SignUpLoading) {
              return Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  color: AppColors.white,
                  child: const Center(child: Loading()));
            }
            return Form(
                key: _formKey,
                child: NestedScrollView(
                  headerSliverBuilder: (context, innerBoxIsScrolled) {
                    return [
                      SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 40),
                            Container(
                              padding: const EdgeInsets.all(16),
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Create",
                                    style: TextStyle(
                                        color: AppColors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.w700),
                                  ),
                                  Text(
                                    "Your Account",
                                    style: TextStyle(
                                        color: AppColors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ];
                  },
                  body: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      borderRadius:
                          BorderRadius.only(topLeft: Radius.circular(200)),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 120),
                        Expanded(
                          child: AutofillGroup(
                            child: ListView(
                              cacheExtent: 1,
                              keyboardDismissBehavior:
                                  ScrollViewKeyboardDismissBehavior.onDrag,
                              children: [
                                AppTextfield(
                                  hint: "Full name",
                                  icon: "assets/svg_textfield/name.svg",
                                  validator: Validators.validateFullName,
                                  controller: _fullNameController,
                                ),
                                const SizedBox(height: 16),
                                CustomDropdownMenu(
                                  hint: "Gender",
                                  icon: "assets/svg_textfield/gender.svg",
                                  items: DropdownItems.gendersOnFind,
                                  validator: Validators.validateGender,
                                  value: selectedGender,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedGender = value;
                                    });
                                  },
                                ),
                                const SizedBox(height: 16),
                                CustomDropdownMenu(
                                  hint: "Blood type",
                                  icon: "assets/svg_textfield/blood.svg",
                                  validator: Validators.validateBloodType,
                                  items: DropdownItems.bloodTypesOnFind,
                                  value: selectedBloodtype,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedBloodtype = value;
                                    });
                                  },
                                ),
                                const SizedBox(height: 16),
                                AppTextfield(
                                  fordate: true,
                                  hint: "Last blood donation",
                                  icon: "assets/svg_textfield/donation.svg",
                                  validator:
                                      Validators.validateLastDonationDate,
                                  controller: _lastdonationController,
                                ),
                                const SizedBox(height: 16),
                                AppTextfield(
                                  fordate: true,
                                  hint: "Date of birth",
                                  icon: "assets/svg_textfield/date.svg",
                                  validator: Validators.validateDateOfBirth,
                                  controller: _dateofbirthController,
                                ),
                                const SizedBox(height: 16),
                                AppTextfield(
                                  hint: "Mobile",
                                  icon: "assets/svg_textfield/phone.svg",
                                  validator: Validators.validateMobile,
                                  controller: _mobileController,
                                ),
                                const SizedBox(height: 16),
                                CustomDropdownMenu(
                                    hint: "Location",
                                    icon: "assets/svg_textfield/location.svg",
                                    validator: Validators.validateLocation,
                                    items: DropdownItems.citiesOnFind,
                                    value: selectedlocation,
                                    onChanged: (value) {
                                      setState(() {
                                        selectedlocation = value;
                                      });
                                    }),
                                const SizedBox(height: 16),
                                AppTextfield(
                                  hint: "E-mail",
                                  icon: "assets/svg_textfield/mail.svg",
                                  validator: Validators.validateEmail,
                                  controller: _emailController,
                                ),
                                const SizedBox(height: 16),
                                AppTextfield(
                                  ispassword: true,
                                  hint: "Password",
                                  icon: "assets/svg_textfield/password.svg",
                                  validator: Validators.validatePassword,
                                  controller: _passwordController,
                                ),
                                const SizedBox(height: 16),
                                AppTextfield(
                                    ispassword: true,
                                    hint: "Confirm password",
                                    icon: "assets/svg_textfield/password.svg",
                                    controller: _confirmPasswordController,
                                    validator: (value) =>
                                        Validators.validateConfirmPassword(
                                            value, _passwordController.text)),
                                const SizedBox(height: 60),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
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
                                final user = SignUpModel.withoutCoordinates(
                                  confirmPassword:
                                      _confirmPasswordController.text,
                                  fullName: _fullNameController.text,
                                  gender: selectedGender.toString(),
                                  bloodType: selectedBloodtype.toString(),
                                  lastBloodDonation:
                                      _lastdonationController.text,
                                  dateOfBirth: _dateofbirthController.text,
                                  mobile: _mobileController.text,
                                  location: selectedlocation.toString(),
                                  email: _emailController.text,
                                  password: _passwordController.text,
                                );

                                context.read<SignUpCubit>().signUp(user);
                              }
                            },
                            child: const Text(
                              "Sign Up",
                              style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Already have an account?",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.black),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context)
                                    .pushReplacementNamed(AppRoutes.singin);
                              },
                              child: const Text(
                                "Sign In",
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.primary,
                                    decoration: TextDecoration.underline),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ));
          },
        ),
      ),
    );
  }
}
