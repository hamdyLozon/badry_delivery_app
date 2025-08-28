import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:badry_flutter_app/features/driver_map/ui/widget/location_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PendingStatusWidget extends StatelessWidget {
  final String sourceLocation;
  final String destinationLocation;
  final String statusText;
  final String? lastUpdateText;
  final UserData? userdata;
  final bool isCancelTripAvailable;
  final void Function()? cancelTrip;

  const PendingStatusWidget({
    super.key,
    required this.sourceLocation,
    required this.destinationLocation,
    required this.statusText,
    this.lastUpdateText,
    this.userdata,
    this.isCancelTripAvailable = false,
    this.cancelTrip,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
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
          padding: EdgeInsets.symmetric(horizontal: 46.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: statusText,
                      style: TextStyles.font14AmberBold,
                    ),
                    // if (lastUpdateText != null)
                    // TextSpan(
                    //   text: ' : $lastUpdateText',
                    //   style: TextStyles.font14SilverGrayBold,
                    // ),
                  ],
                ),
              ),
              verticalSpace(10),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'اسم السائق: ',
                      style: TextStyles.font14LightGrayMedium,
                    ),
                    TextSpan(
                      text: userdata!.name!,
                      style: TextStyles.font14VeryDarkNavyBold,
                    ),
                  ],
                ),
              ),
              // Row(
              //   children: [
              //     // Image.network(
              //     //   '${ApiConstants.apiBaseUrl}public/${userdata?.image}',
              //     //   width: 40.r,
              //     //   height: 40.r,
              //     //   fit: BoxFit.cover,
              //     // ),
              //     Text(
              //       userdata!.name!,
              //       style: TextStyles.font14VeryDarkNavyBold,
              //     )
              //   ],
              // ),
              verticalSpace(10),
              LocationTextWidget(
                hint: 'من',
                address: sourceLocation,
                addressIcon: 'assets/images/ic_amber_circle.svg',
                carSvgPicture: SvgPicture.asset(ConstantImages.amberCarSvg),
              ),
              Padding(
                padding: EdgeInsetsDirectional.only(start: 7.5.w),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/images/ic_line.svg',
                      width: 40.r,
                      height: 30.r,
                    ),
                    horizontalSpace(20),
                    Expanded(
                      child: Container(
                        margin: EdgeInsetsDirectional.only(end: 30.h),
                        width: double.infinity,
                        height: 1.h,
                        color: ColorsManager.mediumLightGray,
                      ),
                    ),
                  ],
                ),
              ),
              LocationTextWidget(
                hint: 'إلى',
                address: destinationLocation,
                addressIcon: 'assets/images/ic_pin.svg',
              ),
              verticalSpace(20),
              if (isCancelTripAvailable)
                Column(
                  children: [
                    CustomButton(
                      onPressed: cancelTrip,
                      buttonName: 'إلغاء الطلب',
                      minWidth: double.infinity,
                    )
                  ],
                ),
            ],
          ),
        ),
        verticalSpace(10),
      ],
    );
  }
}
