import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class BottomNavBar extends StatelessWidget {
  final String icon;
  final double width;
  final double hight;
  final ColorFilter colorFilter;

  const BottomNavBar(
      {super.key,
      required this.icon,
      required this.width,
      required this.hight,
      required this.colorFilter});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: width,
          height: hight,
          decoration: BoxDecoration(
            color: ColorsManager.appPrimaryColor,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        SvgPicture.asset(
          icon,
          height: 30.h,
          width: 30.w,
          colorFilter: colorFilter,
        ),
        SizedBox(),
      ],
    );
  }
}
