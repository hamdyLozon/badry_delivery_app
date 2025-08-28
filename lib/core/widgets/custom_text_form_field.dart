import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextFormField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final int? maxLines;
  final String? Function(String?) validator;
  final bool? obSecure;
  final TextInputType? textInputType;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? contentPadding;
  final bool? readOnly;
  const CustomTextFormField({
    super.key,
    required this.hintText,
    required this.controller,
    required this.validator,
    this.maxLines,
    this.obSecure,
    this.textInputType,
    this.focusedBorder,
    this.enabledBorder,
    this.suffixIcon,
    this.prefixIcon,
    this.backgroundColor,
    this.hintStyle,
    this.contentPadding,
    this.readOnly, this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines ?? 1,
      controller: controller,
      validator: validator,
      cursorColor: ColorsManager.yellowPrimarySwatch,
      obscureText: obSecure.onNull(),
      keyboardType: textInputType ?? TextInputType.text,
      textInputAction: TextInputAction.next,
      readOnly: readOnly ?? false,
      style: textStyle ?? TextStyles.font16OffwhiteRegular,
      decoration: InputDecoration(
          isDense: true,
          contentPadding: contentPadding ??
              EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
          focusedBorder: focusedBorder ??
              OutlineInputBorder(
                borderSide: const BorderSide(
                  color: ColorsManager.yellowPrimarySwatch,
                  width: 1.3,
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
          enabledBorder: enabledBorder ??
              OutlineInputBorder(
                borderSide: const BorderSide(
                  color: ColorsManager.lighterGray,
                  width: 1.3,
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.red,
              width: 1.3,
            ),
            borderRadius: BorderRadius.circular(8.0),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.red,
              width: 1.3,
            ),
            borderRadius: BorderRadius.circular(8.0),
          ),
          filled: true,
          prefixIcon: prefixIcon,
          hintStyle: hintStyle ?? TextStyles.font14LightGrayRegular,
          hintText: hintText,
          suffixIcon: suffixIcon,
          
          fillColor: backgroundColor ?? Colors.transparent),
    );
  }
}
