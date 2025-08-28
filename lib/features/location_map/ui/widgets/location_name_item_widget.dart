import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationNameItemWidget extends StatelessWidget {
  const LocationNameItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
            margin: EdgeInsetsDirectional.only(
                start: 8.w, end: 8.w, top: 4.h, bottom: 8.h),
            color: Colors.white,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Container(
              alignment: Alignment.center,
              margin: EdgeInsetsDirectional.symmetric(
                horizontal: 25.w,
              ),
              child: Text(
                'University of Islamic',
                style: TextStyles.font14VeryDarkNavyRegular,
              ),
            ),
          );
        
  }
}