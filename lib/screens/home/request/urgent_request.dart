import 'package:blood_bridge/components/app_appbar.dart';
import 'package:blood_bridge/components/app_textfield.dart';
import 'package:blood_bridge/components/chatbot.dart';
import 'package:blood_bridge/components/custom_dialog.dart';
import 'package:blood_bridge/components/drop_down_items.dart';
import 'package:blood_bridge/components/drop_down_menu.dart';
import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/components/validators.dart';
import 'package:blood_bridge/config/data/cubit/rq_me_urgent/rq_me_urgent_cubit.dart';
import 'package:blood_bridge/config/data/cubit/rq_other_urgent/rq_other_urgent_cubit.dart';
import 'package:blood_bridge/screens/home/main.dart';
import 'package:blood_bridge/screens/home/request/regula_request.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Urgentrequest extends StatefulWidget {
  const Urgentrequest({super.key});

  @override
  State<Urgentrequest> createState() => _UrgentrequestState();
}

class _UrgentrequestState extends State<Urgentrequest> {
  final _formkey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _mobile = TextEditingController();
  String? selectedBloodtype;
  String? selectedHospital;
  String? selectedHospital2;

  bool others = false;
  String currentoption = options[0];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: const AppAppbar(title: "Urgent Request"),
      floatingActionButton: const Chatbotbutton(),
      bottomNavigationBar: const SizedBox(
        height: 94,
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => RqMeUrgentCubit(),
          ),
          BlocProvider(
            create: (context) => RqOtherUrgentCubit(),
          )
        ],
        child: Form(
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
                      ? BlocConsumer<RqOtherUrgentCubit, RqOtherUrgentState>(
                          listener: (context, state) {
                          if (state is RqOtherUrgentSuccess) {
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(
                              builder: (context) {
                                return const Main(
                                  idonation: true,
                                );
                              },
                            ));
                          } else if (state is RqOtherUrgentFailure) {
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
                          if (state is RqOtherUrgentLoading) {
                            return Container(
                                width: MediaQuery.of(context).size.width,
                                height: MediaQuery.of(context).size.height,
                                color: AppColors.white,
                                child: const Center(child: Loading()));
                          }
                          return Column(
                            children: [
                              _request(
                                "Patient name",
                                validator: Validators.validateFullName,
                                _name,
                              ),
                              _dropmenu("Blood type", "",
                                  DropdownItems.bloodTypesOnFind, (value) {
                                setState(() {
                                  selectedBloodtype = value;
                                });
                              }, Validators.validateBloodType,
                                  selectedBloodtype),
                              _request("Mobile", _mobile,
                                  numbers: true,
                                  validator: Validators.validateMobile),
                              _dropmenu(
                                  "Hospital", "", DropdownItems.hospitalsOnFind,
                                  (value) {
                                setState(() {
                                  selectedHospital = value;
                                });
                              }, Validators.validateHospital, selectedHospital),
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
                                            .read<RqOtherUrgentCubit>()
                                            .submitDonation(
                                              patientName: _name.text,
                                              bloodType:
                                                  selectedBloodtype.toString(),
                                              phone: _mobile.text,
                                              hospital: selectedHospital,
                                            );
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
                      : BlocConsumer<RqMeUrgentCubit, RqMeUrgentState>(
                          listener: (context, state) {
                          if (state is RqMeUrgenSuccess) {
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(
                              builder: (context) {
                                return const Main(
                                  idonation: true,
                                );
                              },
                            ));
                          } else if (state is RqMeUrgenFailure) {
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
                          if (state is RqMeUrgenLoading) {
                            return Container(
                                width: MediaQuery.of(context).size.width,
                                height: MediaQuery.of(context).size.height,
                                color: AppColors.white,
                                child: const Center(child: Loading()));
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _dropmenu(
                                  "Hospital", "", DropdownItems.hospitalsOnFind,
                                  (value) {
                                setState(() {
                                  selectedHospital2 = value;
                                });
                              }, Validators.validateHospital,
                                  selectedHospital2),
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
                                            .read<RqMeUrgentCubit>()
                                            .submitDonation(selectedHospital2);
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
                        })
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _request(title, controller,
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
