import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/extensions.dart';
import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/routing/routes.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/location_map/data/model/nearest_trainers_response.dart';
import 'package:badry_flutter_app/features/names_of_closest_coaches.dart/ui/widgets/trainer_image_widget.dart';
import 'package:badry_flutter_app/features/names_of_closest_coaches.dart/ui/widgets/coach_name_and_rate.dart';
import 'package:badry_flutter_app/features/names_of_closest_coaches.dart/ui/widgets/number_of_booking_and_minutes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ClosestRainerItemWidget extends StatelessWidget {
  final TrainerResponse trainerResponse;
  const ClosestRainerItemWidget({super.key, required this.trainerResponse});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          Routes.bookingScreen,
          arguments: {ConstantString.nearestTrainers: trainerResponse.id},
        );
      },
      child: Container(
        alignment: AlignmentDirectional.topCenter,
        margin: EdgeInsetsDirectional.only(
          start: 28.w,
          end: 28.w,
          bottom: 8.h,
          top: 4.h,
        ),
        padding: EdgeInsetsDirectional.only(
          start: 20.w,
          end: 35.w,
          top: 20.h,
        ),
        decoration: BoxDecoration(
          color: ColorsManager.ironGray,
          borderRadius: BorderRadius.all(
            Radius.circular(8.r),
          ),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TrainerImageWidget(
                  image: trainerResponse.image!,
                ),
                horizontalSpace(10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CoachNameAndRate(
                        trainerResponse: trainerResponse,
                      ),
                      verticalSpace(17),
                      NumberOfBookingAndMinutes(
                        trainerResponse: trainerResponse,
                      ),
                      verticalSpace(8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            trainerResponse.careName ?? '',
                            style: TextStyles.font14OfLightSilverMedium,
                          ),
                          SvgPicture.asset(ConstantImages.amberCarSvg),
                        ],
                      ),
                      verticalSpace(8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            trainerResponse.distance ?? '',
                            style: TextStyles.font14OfLightSilverMedium,
                          ),
                          Text(
                            'المسافة',
                            style: TextStyles.font14AmberMedium,
                          ),
                        ],
                      ),
                      verticalSpace(8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            trainerResponse.estimatedTimeText ?? '',
                            style: TextStyles.font14OfLightSilverMedium,
                          ),
                          Text(
                            'الوقت التقديري',
                            style: TextStyles.font14AmberMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            verticalSpace(16),
            Container(
              color: Colors.white.withValues(alpha: 0.4),
              width: double.infinity,
              height: 1,
            ),
            verticalSpace(10),
            Text(
              'السعر: ${trainerResponse.priceHour} ريال',
              style: TextStyles.font14AppPrimaryColorBold,
            ),
            verticalSpace(8),
          ],
        ),
      ),
    );
  }
}
