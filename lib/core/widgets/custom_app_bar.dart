import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';

PreferredSizeWidget? customAppBar(
  BuildContext context, {
  String? title,
  Widget? textWidget,
  Widget? suffixIcon,
  Color? suffixIconColor,
  Color? backgroundColor,
  List<Widget>? actions,
  bool? centerTitle,
}) {
  return AppBar(
    elevation: 0,
    centerTitle: centerTitle ?? false,
    backgroundColor: backgroundColor ?? Colors.white,
    title: textWidget ??
        Text(
          title ?? '',
          style: TextStyles.font20DarkerGrayBold,
        ),
    leading: suffixIcon ??
        IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: suffixIconColor ?? Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
    actions: actions ?? [],
  );
}
