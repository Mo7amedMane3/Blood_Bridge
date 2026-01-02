import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/app_textfield.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/components/drop_down_items.dart';
import 'package:blood_bridge/components/drop_down_menu.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/components/validators.dart';
import 'package:blood_bridge/config/data/cubit/re_me_donation/re_me_donation_cubit.dart';
import 'package:blood_bridge/config/data/cubit/rg_other_donation/rg_other_donation_cubit.dart';

import 'package:blood_bridge/screens/home/main.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegulaRequest extends StatefulWidget {
  const RegulaRequest({super.key});

  @override
  State<RegulaRequest> createState() => _RegulaRequestState();
}

List<String> options = ["personal", "other"];

class _RegulaRequestState extends State<RegulaRequest> {
  final _formkey = GlobalKey<FormState>();
  final _bloodneed1 = TextEditingController();
  final _bloodneed2 = TextEditingController();
  final _amount1 = TextEditingController();
  final _amount2 = TextEditingController();
  final _appointment1 = TextEditingController();
  final _appoinment2 = TextEditingController();
  final _name = TextEditingController();
  final _age = TextEditingController();
  final _mobile = TextEditingController();
  String? selectedBloodtype;
  String? selectedHospital;
  String? selectedHospital2;
  String? selectedGender;
  bool others = false;
  String currentoption = options[0];
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ReMeDonationCubit(),
        ),
        BlocProvider(
          create: (context) => RgOtherDonationCubit(),
        ),
      ],
      child: Scaffold(
        extendBody: true,
        appBar: const AppAppbar(title: "Regular Request"),
        floatingActionButton: const Chatbotbutton(),
        bottomNavigationBar: const SizedBox(
          height: 94,
        ),
        body: Form(
          key: _formkey,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const Text(
                    "Please let us know if you need the blood for yourself or for someone else ",
                    style: TextStyle(
                        color: AppColors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        height: 24,
                        width: 24,
                        child: Radio(
                          activeColor: AppColors.primary,
                          value: options[0],
                          groupValue: currentoption,
                          onChanged: (value) {
                            setState(() {
                              currentoption = value.toString();
                              others = false;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "My self",
                        style: TextStyle(
                            color: AppColors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                      ),
                      const Spacer(
                        flex: 1,
                      ),
                      SizedBox(
                        height: 24,
                        width: 24,
                        child: Radio(
                          activeColor: AppColors.primary,
                          value: options[1],
                          groupValue: currentoption,
                          onChanged: (value) {
                            setState(() {
                              currentoption = value.toString();
                              others = true;
                            });
                          },
                        ),
                      ),
                      const Text(
                        "Others",
                        style: TextStyle(
                            color: AppColors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                      ),
                      const Spacer(
                        flex: 2,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  others
                      ? BlocConsumer<RgOtherDonationCubit,
                          RgOtherDonationState>(listener: (context, state) {
                          if (state is RgOtherDonationSuccess) {
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(
                              builder: (context) {
                                return const Main(
                                  idonation: true,
                                );
                              },
                            ));
                          } else if (state is RgOtherDonationFailure) {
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
                          if (state is RgOtherDonationLoading) {
                            return Container(
                                width: MediaQuery.of(context).size.width,
                                height: MediaQuery.of(context).size.height,
                                color: AppColors.white,
                                child: const Center(child: Loading()));
                          }
                          return Column(
                            children: [
                              _request("Patient name", _name),
                              _request("Age", _age,
                                  numbers: true,
                                  validator: Validators.validateAge),
                              _dropmenu(
                                  "Gender", "", DropdownItems.gendersOnFind,
                                  (value) {
                                setState(() {
                                  selectedGender = value;
                                });
                              }, Validators.validateGender, selectedGender),
                              _request("Mobile", _mobile,
                                  numbers: true,
                                  validator: Validators.validateMobile),
                              _dropmenu("Blood Type", "",
                                  DropdownItems.bloodTypesOnFind, (value) {
                                setState(() {
                                  selectedBloodtype = value;
                                });
                              }, Validators.validateBloodType,
                                  selectedBloodtype),
                              _dropmenu(
                                  "Hospital", "", DropdownItems.hospitalsOnFind,
                                  (value) {
                                setState(() {
                                  selectedHospital = value;
                                });
                              }, Validators.validateHospital, selectedHospital),
                              _request(
                                "Why do you need blood ?",
                                _bloodneed2,
                              ),
                              _request(
                                "What is the amount you need ?",
                                _amount2,
                                validator: Validators.validateBloodQuantity,
                                numbers: true,
                              ),
                              _request("Appointment", _appoinment2,
                                  numbers: true,
                                  fordate: true,
                                  validator:
                                      Validators.validateAppointmentDate),
                              const SizedBox(
                                height: 30,
                              ),
                              Center(
                                child: Container(
                                  height: 59,
                                  width: 343,
                                  decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      borderRadius: BorderRadius.circular(10)),
                                  child: TextButton(
                                    style: const ButtonStyle(
                                        overlayColor: WidgetStatePropertyAll(
                                            AppColors.primary)),
                                    onPressed: () {
                                      if (_formkey.currentState!.validate()) {
                                        context
                                            .read<RgOtherDonationCubit>()
                                            .submitDonation(
                                                _bloodneed2.text,
                                                int.parse(_amount2.text),
                                                _appoinment2.text,
                                                _name.text,
                                                selectedGender.toString(),
                                                selectedBloodtype.toString(),
                                                _mobile.text,
                                                selectedHospital,
                                                int.parse(_age.text));
                                      }
                                    },
                                    child: const Text(
                                      "Register Now",
                                      style: TextStyle(
                                          color: AppColors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 24,
                              )
                            ],
                          );
                        })
                      : BlocConsumer<ReMeDonationCubit, ReMeDonationState>(
                          listener: (context, state) {
                            if (state is ReMeDonationSuccess) {
                              Navigator.pushReplacement(context,
                                  MaterialPageRoute(
                                builder: (context) {
                                  return const Main(
                                    idonation: true,
                                  );
                                },
                              ));
                            } else if (state is ReMeDonationFailure) {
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
                            if (state is ReMeDonationLoading) {
                              return Container(
                                  width: MediaQuery.of(context).size.width,
                                  height: MediaQuery.of(context).size.height,
                                  color: AppColors.white,
                                  child: const Center(child: Loading()));
                            }
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _request(
                                    "Why do you need blood ?", _bloodneed1),
                                _request(
                                    "What is the amount you need ?", _amount1,
                                    numbers: true,
                                    validator:
                                        Validators.validateBloodQuantity),
                                _dropmenu("Hospital", "",
                                    DropdownItems.hospitalsOnFind, (value) {
                                  setState(() {
                                    selectedHospital2 = value;
                                  });
                                }, Validators.validateHospital,
                                    selectedHospital2),
                                _request("Appointment", _appointment1,
                                    validator:
                                        Validators.validateAppointmentDate,
                                    fordate: true),
                                const SizedBox(
                                  height: 30,
                                ),
                                Center(
                                  child: Container(
                                    height: 59,
                                    width: 343,
                                    decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: TextButton(
                                      style: const ButtonStyle(
                                          overlayColor: WidgetStatePropertyAll(
                                              AppColors.primary)),
                                      onPressed: () {
                                        if (_formkey.currentState!.validate()) {
                                          context
                                              .read<ReMeDonationCubit>()
                                              .submitDonation(
                                                  _bloodneed1.text,
                                                  int.parse(_amount1.text),
                                                  _appointment1.text,
                                                  selectedHospital2);
                                        }
                                      },
                                      child: const Text(
                                        "Register Now",
                                        style: TextStyle(
                                            color: AppColors.white,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _request(final String title, controller,
      {fordate = false, numbers = false, validator}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
              color: AppColors.black,
              fontSize: 16,
              fontWeight: FontWeight.w500),
        ),
        const SizedBox(
          height: 16,
        ),
        AppTextfield(
          validator: validator,
          numbers: numbers,
          hint: "",
          controller: controller,
          fordate: fordate,
        ),
        const SizedBox(
          height: 16,
        ),
      ],
    );
  }

  Widget _dropmenu(lable, hint, items, onChanged, validator, value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          lable,
          style: const TextStyle(
              color: AppColors.black,
              fontSize: 16,
              fontWeight: FontWeight.w500),
        ),
        const SizedBox(
          height: 16,
        ),
        CustomDropdownMenu(
            hint: hint,
            items: items,
            validator: validator,
            value: value,
            onChanged: onChanged),
        const SizedBox(
          height: 16,
        ),
      ],
    );
  }
}
