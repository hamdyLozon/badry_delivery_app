import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LocationTextWidget extends StatelessWidget {
  final String address;
  final String addressIcon;
  final SvgPicture? carSvgPicture;
  final String hint;
  const LocationTextWidget(
      {super.key,
      required this.address,
      required this.addressIcon,
      this.carSvgPicture,
      required this.hint});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hint,
                        style: TextStyles.font14LightGrayMedium,
                      ),
                      Text(
                        address,
                        style: TextStyles.font14VeryDarkGrayBold,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          carSvgPicture ?? SizedBox.shrink(),
        ],
      ),
    );
  }
}
