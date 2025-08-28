import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/driver_client_map/data/model/location_model.dart';
import 'package:badry_flutter_app/features/driver_client_map/logic/map_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LocationDetailsBottomSheet extends StatelessWidget {
  final LocationModel location;
  final SearchContext contextType;
  final void Function()? onPressed;

  const LocationDetailsBottomSheet({
    super.key,
    required this.location,
    required this.contextType,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSource = contextType == SearchContext.source;
    final String title = isSource ? 'نقطة الانطلاق ' : 'نقطة الوصول';
    final String buttonText =
        isSource ? 'تأكيد  نقطة الانطلاق' : 'تأكيد نقطة الوصول ';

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
                        title,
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
                  Expanded(
                    child: Text(
                      location.address ?? '',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.font14LightGrayMedium,
                    ),
                  ),
                  Text(
                    'العنوان',
                    style: TextStyles.font13LighterGrayRegular,
                  )
                ],
              ),
              CustomButton(
                minWidth: double.infinity,
                height: 40,
                onPressed: onPressed,
                buttonName: buttonText,
              )
            ],
          ),
        ),
      ],
    );
  }
}
