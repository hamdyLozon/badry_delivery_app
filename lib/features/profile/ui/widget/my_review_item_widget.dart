import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/networking/api_constants.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/profile/data/model/rating_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class MyReviewItemWidget extends StatelessWidget {
  final Rating rating;
  const MyReviewItemWidget({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 40),
          padding: EdgeInsetsDirectional.only(top: 60.h, bottom: 16.h),
          decoration: BoxDecoration(
            color: ColorsManager.moreOffWhite,
            borderRadius: BorderRadius.all(
              Radius.circular(8.r),
            ),
            border: Border.all(color: ColorsManager.amber),
          ),
          child: Column(
            children: [
              Text(
                rating.client!.name!,
                style: TextStyles.font20DarkerGrayBold,
              ),
              Padding(
                padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 32.w, vertical: 16.h),
                child: Card(
                  color: ColorsManager.lightOffWhite,
                  child: Padding(
                    padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 30.w, vertical: 16.h),
                    child: Text(
                      rating.note!,
                      textAlign: TextAlign.center,
                      style: TextStyles.font16DarkerGrayRegular,
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  5,
                  (index) {
                    return SvgPicture.asset(
                      height: 30,
                      width: 30,
                      index < rating.starsNo!
                          ? ConstantImages.fillStareSvg
                          : ConstantImages.darkStarSvg,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              decoration: BoxDecoration(
                color: ColorsManager.moreOffWhite,
                borderRadius: BorderRadius.all(
                  Radius.circular(50.r),
                ),
                border: Border.all(color: ColorsManager.amber),
              ),
              child: CircleAvatar(
                radius: 40,
                backgroundImage:
                    NetworkImage('${ApiConstants.apiBaseUrl}public/${rating.client!.image}'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
