import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LocationTextBlocBuilder extends StatelessWidget {
  final String address;
  final String addressIcon;
  final SvgPicture? carSvgPicture;
  final void Function() onTap;
  final String hint;
  const LocationTextBlocBuilder(
      {super.key,
      required this.address,
      required this.addressIcon,
      this.carSvgPicture,
      required this.onTap, required this.hint});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsetsDirectional.only(end: 8.w, start: 1.h),
                child: SvgPicture.asset(
                  addressIcon,
                  width: 20.r,
                  height: 20.r,
                ),
              ),
              horizontalSpace(10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hint,
                    style: TextStyles.font14LightGrayMedium,
                  ),
                  SizedBox(
                    width: 100,
                    child: Text(
                      maxLines: 1,
                      address,
                      style: TextStyles.font14VeryDarkGrayBold,
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: onTap,
                child: Text(
                  'تعديل',
                  style: TextStyles.font14AmberMedium,
                ),
              )
            ],
          ),
          carSvgPicture ?? SizedBox.shrink()
        ],
      ),
    );
  }
}
