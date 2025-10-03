import 'package:eventlyproject/utils/app_styles.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';

typedef OnValidator = String? Function(String?)?;

class CustomTextFormField extends StatelessWidget {
  Color borderSideColor;
  String? hintText;
  String? labelText;
  TextStyle? hintStyle;
  TextStyle? labelStyle;
  Widget? prefixIcon;
  Widget? suffixIcon;
  OnValidator? validator;
  TextInputType? keyboardType;
  bool? obscureText;
  String? obscuringCharacter;
  TextEditingController controller;
  int? maxLines;
  CustomTextFormField({
    super.key,
    this.borderSideColor = AppColors.greyColor,
    this.hintText,
    this.maxLines = 1,
    this.labelText,
    this.hintStyle,
    this.labelStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.obscuringCharacter,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      validator: validator,
      maxLines: maxLines,
      keyboardType: keyboardType,
      obscureText: obscureText!,
      controller: controller,
      obscuringCharacter: obscuringCharacter ?? '.',
      style: TextStyle(
        color: isDark ? AppColors.whiteColor : AppColors.blackColor,
      ),
      decoration: InputDecoration(
        enabledBorder: buildDecorationBorder(borderSideColor: borderSideColor),
        focusedBorder: buildDecorationBorder(borderSideColor: borderSideColor),
        errorBorder: buildDecorationBorder(borderSideColor: AppColors.redColor),
        focusedErrorBorder: buildDecorationBorder(
          borderSideColor: AppColors.redColor,
        ),
        hintText: hintText,
        hintStyle:
            hintStyle ??
            (isDark ? AppStyles.medium16white : AppStyles.medium16grey),

        labelText: labelText,
        labelStyle: labelStyle ?? AppStyles.medium16grey,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }
}

OutlineInputBorder buildDecorationBorder({required Color borderSideColor}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: borderSideColor, width: 1),
  );
}
