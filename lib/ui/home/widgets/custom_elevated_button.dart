import 'package:eventlyproject/utils/app_colors.dart';
import 'package:eventlyproject/utils/app_styles.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color? backgroundColor;
  final Color? borderColor;
  final TextStyle? textStyle;
  final bool hasIcon;
  final Widget? iconName;
  final MainAxisAlignment? mainAxisAlignment;

  const CustomElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.backgroundColor = AppColors.primaryLight,
    this.borderColor = AppColors.transparentColor,
    this.textStyle,
    this.hasIcon = false,
    this.iconName,
    this.mainAxisAlignment,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: backgroundColor,
        padding: EdgeInsets.symmetric(vertical: height * 0.02),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(width: 2, color: borderColor!),
        ),
      ),
      onPressed: onPressed,
      child: hasIcon
          ? Row(
              mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
              children: [
                iconName ?? SizedBox(),
                SizedBox(width: width * 0.02),
                Text(text, style: textStyle ?? AppStyles.medium20white),
              ],
            )
          : Text(text, style: textStyle ?? AppStyles.medium20white),
    );
  }
}
