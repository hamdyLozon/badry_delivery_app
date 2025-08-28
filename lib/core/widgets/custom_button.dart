import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final void Function()? onPressed;
  final String? buttonName;
  final double? minWidth;
  final Widget? child;
  final Color? color;
  final double? height;
  final ShapeBorder? shapeBorder;
  final double? elevation;
  final EdgeInsetsGeometry? padding;
  const CustomButton(
      {super.key,
      required this.onPressed,
      this.buttonName,
      this.minWidth,
      this.child,
      this.color,
      this.height,
      this.shapeBorder,
      this.elevation,
      this.padding});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      padding: padding,
      onPressed: onPressed,
      minWidth: minWidth.onNull(),
      height: height ?? 48.h,
      color: color ?? ColorsManager.amber,
      elevation: elevation ?? 2,
      disabledColor: ColorsManager.gray,
      shape: shapeBorder ??
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              8.r,
            ),
          ),
      child: child ??
          Text(
            buttonName.onNull(),
            style: TextStyles.font16WhiteRegular,
          ),
    );
  }
}
