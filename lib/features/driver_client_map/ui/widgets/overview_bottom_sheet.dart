import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/location_model.dart';
import 'package:badry_flutter_app/features/driver_client_map/ui/widgets/location_text_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

// Import Driver List Scren later

class OverviewBottomSheet extends StatelessWidget {
  final LocationModel sourceLocation;
  final LocationModel destinationLocation;
  final VoidCallback onConfirmPressed;
  final VoidCallback onSourceTap;
  final VoidCallback onDestinationTap;

  const OverviewBottomSheet({
    super.key,
    required this.sourceLocation,
    required this.destinationLocation,
    required this.onConfirmPressed,
    required this.onSourceTap,
    required this.onDestinationTap,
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
            children: [
              LocationTextBlocBuilder(
                hint: 'من',
                address: sourceLocation.address!,
                addressIcon: 'assets/images/ic_amber_circle.svg',
                carSvgPicture: SvgPicture.asset(ConstantImages.amberCarSvg),
                onTap: onSourceTap,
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
              LocationTextBlocBuilder(
                hint: 'إلى',
                address: destinationLocation.address!,
                addressIcon: 'assets/images/ic_pin.svg',
                onTap: onDestinationTap,
              ),
              CustomButton(
                minWidth: double.infinity,
                height: 40,
                onPressed: onConfirmPressed,
                buttonName: 'تأكيد الرحلة',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

