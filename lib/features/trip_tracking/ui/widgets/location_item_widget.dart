import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationItemWidget extends StatelessWidget {
  final Widget icon;
  final String text;
  const LocationItemWidget({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsetsDirectional.only(end: 8.w),
          child: icon,
        ),
        horizontalSpace(10),
        Text(
          text,
          style: TextStyles.font14VeryDarkGrayBold,
        ),
      ],
    );
  }
}
