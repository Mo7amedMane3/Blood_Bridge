import 'package:blood_bridge/components/loading.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomDropdownMenu extends StatelessWidget {
  final String? hint;
  final String? icon;
  final DropdownSearchOnFind<String> items;
  final String? value;
  final void Function(String?)? onChanged;
  final String? Function(String?)? validator;
  final bool issearsh;

  const CustomDropdownMenu({
    super.key,
    this.hint,
    this.icon,
    required this.items,
    this.value,
    this.onChanged,
    this.validator,
    this.issearsh = false,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<String>(
      validator: validator,
      onChanged: onChanged,
      selectedItem: value,
      items: items,
      filterFn: (item, filter) =>
          item.toLowerCase().contains(filter.toLowerCase()),
      popupProps: PopupProps.menu(
          loadingBuilder: (context, searchEntry) =>
              Align(heightFactor: 2, widthFactor: 25, child: Loading()),
          searchDelay: Duration.zero,
          fit: FlexFit.loose,
          itemBuilder: (context, item, isDisabled, isSelected) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.gray,
                    width: 1,
                  ),
                ),
              ),
              child: Text(
                item,
                style: const TextStyle(color: AppColors.black, fontSize: 14),
              ),
            );
          },
          showSearchBox: issearsh,
          menuProps: const MenuProps(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            backgroundColor: AppColors.white,
          ),
          searchFieldProps: TextFieldProps(
            focusNode: FocusNode(canRequestFocus: true),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
            cursorColor: AppColors.primary,
            cursorHeight: 16,
            decoration: InputDecoration(
              hintText: "Search",
              hintStyle: TextStyle(
                  fontSize: 11,
                  color: AppColors.black.withOpacity(0.3),
                  fontWeight: FontWeight.w500),
              enabledBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide(color: AppColors.primary),
              ),
              disabledBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide(color: AppColors.primary),
              ),
              errorBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide(color: AppColors.primary),
              ),
              errorStyle: const TextStyle(
                fontSize: 11,
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
              isDense: true,
              focusedBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide(color: AppColors.primary),
              ),
              focusedErrorBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide(color: AppColors.primary),
              ),
            ),
          )),
      decoratorProps: DropDownDecoratorProps(
        baseStyle: const TextStyle(
          fontSize: 14,
          color: AppColors.black,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
              fontSize: 11,
              color: AppColors.black.withOpacity(0.3),
              fontWeight: FontWeight.w500),
          suffixIconColor: AppColors.primary,
          prefixIcon: icon != null
              ? SvgPicture.asset(
                  icon!,
                  fit: BoxFit.scaleDown,
                )
              : null,
          enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: AppColors.primary),
          ),
          disabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: AppColors.primary),
          ),
          errorBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: AppColors.primary),
          ),
          errorStyle: const TextStyle(
            fontSize: 11,
            color: AppColors.primary,
            fontWeight: FontWeight.w500,
          ),
          isDense: true,
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: AppColors.primary),
          ),
          focusedErrorBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}
