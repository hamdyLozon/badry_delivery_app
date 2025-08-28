import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomHintTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final int? maxLines;
  final String? Function(String?) validator;
  final bool? obSecure;
  final TextInputType? textInputType;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final TextStyle? hintStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? contentPadding;
  final bool? readOnly;
  const CustomHintTextField(
      {super.key,
      required this.hintText,
      required this.controller,
      this.maxLines,
      required this.validator,
      this.obSecure,
      this.textInputType,
      this.focusedBorder,
      this.enabledBorder,
      this.hintStyle,
      this.prefixIcon,
      this.suffixIcon,
      this.backgroundColor,
      this.contentPadding,
      this.readOnly});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerRight,
      children: [
        TextFormField(
          controller: controller,
          readOnly: readOnly ?? false,
          style: TextStyles.font16BlackRegular,
          textAlign: TextAlign.end,
          validator: validator,
          decoration: InputDecoration(
              isDense: true,
              contentPadding: contentPadding ??
                  EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
              focusedBorder: focusedBorder ??
                  OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: ColorsManager.amber,
                      width: 1.3,
                    ),
                    borderRadius: BorderRadius.circular(8.0.r),
                  ),
              enabledBorder: enabledBorder ??
                  OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: ColorsManager.littleDarkGray,
                      width: 1.3,
                    ),
                    borderRadius: BorderRadius.circular(8.0.r),
                  ),
              errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Colors.red,
                  width: 1.3,
                ),
                borderRadius: BorderRadius.circular(8.0.r),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Colors.red,
                  width: 1.3,
                ),
                borderRadius: BorderRadius.circular(8.0.r),
              ),
              filled: true,
              prefixIcon: prefixIcon,
              suffixIcon: suffixIcon,
              fillColor: backgroundColor ?? Colors.transparent),
        ),
        Positioned(
          right: 18.w,
          child: IgnorePointer(
            child: Text(
              hintText,
              style: TextStyles.font16BlackRegular,
            ),
          ),
        ),
      ],
    );
  }
}
