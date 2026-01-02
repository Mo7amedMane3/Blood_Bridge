import 'package:blood_bridge/style/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppTextfield extends StatefulWidget {
  const AppTextfield({
    super.key,
    required this.hint,
    this.controller,
    this.validator,
    this.ispassword = false,
    this.icon,
    this.fordate = false,
    this.numbers = false,
  });
  final String hint;

  final dynamic controller;
  final dynamic validator;
  final bool ispassword;
  final String? icon;
  final bool fordate;
  final bool numbers;

  @override
  State<AppTextfield> createState() => _AppTextfieldState();
}

class _AppTextfieldState extends State<AppTextfield> {
  bool? obscureText;
  @override
  void initState() {
    if (widget.ispassword == true) {
      obscureText = true;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        inputFormatters: [
          widget.numbers
              ? FilteringTextInputFormatter.digitsOnly
              : FilteringTextInputFormatter.deny("")
        ],
        style: const TextStyle(
          fontSize: 14,
          color: AppColors.black,
          fontWeight: FontWeight.w500,
        ),
        readOnly: widget.fordate,
        selectionControls: MaterialTextSelectionControls(),
        cursorHeight: 15,
        obscureText: obscureText ?? false,
        validator: widget.validator,
        controller: widget.controller,
        cursorColor: AppColors.primary,
        decoration: InputDecoration(
          isDense: true,
          errorStyle: const TextStyle(
            fontSize: 11,
            color: AppColors.primary,
            fontWeight: FontWeight.w500,
          ),
          focusedErrorBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              borderSide: BorderSide(color: AppColors.primary)),
          errorBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              borderSide: BorderSide(color: AppColors.primary)),
          hintText: widget.hint,
          hintStyle: TextStyle(
              fontSize: 11,
              color: AppColors.black.withOpacity(0.3),
              fontWeight: FontWeight.w500),
          enabledBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              borderSide: BorderSide(color: AppColors.primary)),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primary),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          prefixIcon: widget.icon == null
              ? null
              : Container(
                  padding: const EdgeInsets.only(left: 16, right: 8),
                  child: SvgPicture.asset(widget.icon!),
                ),
          prefixIconConstraints:
              const BoxConstraints(maxHeight: 24, maxWidth: 60),
          suffixIcon: widget.ispassword
              ? IconButton(
                  onPressed: () {
                    if (obscureText == false) {
                      setState(() {
                        obscureText = true;
                      });
                    } else {
                      setState(() {
                        obscureText = false;
                      });
                    }
                  },
                  icon: SvgPicture.asset("assets/svg_textfield/hidden.svg"))
              : null,
        ),
        onTap: widget.fordate
            ? () async {
                final DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now().add(const Duration(days: 14)),
                  builder: (BuildContext context, Widget? child) {
                    return Theme(
                      data: Theme.of(context).copyWith(
                        colorScheme: const ColorScheme.light(
                          primary: AppColors.primary,
                          onPrimary: Colors.white,
                          onSurface: AppColors.black,
                        ),
                        textButtonTheme: TextButtonThemeData(
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.primary,
                          ),
                        ),
                      ),
                      child: child!,
                    );
                  },
                );

                if (pickedDate != null) {
                  final formattedDate =
                      "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                  widget.controller.text = formattedDate;
                }
              }
            : null);
  }
}
