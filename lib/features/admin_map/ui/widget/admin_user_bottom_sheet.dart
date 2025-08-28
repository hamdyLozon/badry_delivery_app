import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AdminUserBottomSheet extends StatelessWidget {
  final String address;
  final UserData userData;
  const AdminUserBottomSheet(
      {super.key, required this.address, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60.w,
            height: 6.h,
            margin: EdgeInsets.only(bottom: 16.h, top: 10.h),
            decoration: BoxDecoration(
              color: ColorsManager.moreLightGray,
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          Container(
            padding: EdgeInsetsDirectional.only(
                start: 46.w, end: 46.w, bottom: 12.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          color: Colors.black,
                        ),
                        Text(
                          'بيانات السائق',
                          style: TextStyles.font14VeryDarkGrayBold,
                        ),
                      ],
                    ),
                    SvgPicture.asset(ConstantImages.amberCarSvg),
                  ],
                ),
                Container(
                  margin: EdgeInsets.symmetric(vertical: 10.h),
                  width: double.infinity,
                  height: 3,
                  color: ColorsManager.offWhite,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'الاسم',
                      style: TextStyles.font13LighterGrayRegular,
                    ),
                    Text(
                      userData.name ?? '',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.font14LightGrayMedium,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'العنوان',
                      style: TextStyles.font13LighterGrayRegular,
                    ),
                    Text(
                      address,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.font14LightGrayMedium,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'السيارة',
                      style: TextStyles.font13LighterGrayRegular,
                    ),
                    Text(
                      userData.careName ?? '',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.font14LightGrayMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
