import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/notifications/data/model/notifications_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class NotificationItemForDriverWidget extends StatelessWidget {
  final NotificationItem notificationItem;
  const NotificationItemForDriverWidget(
      {super.key, required this.notificationItem});

  @override
  Widget build(BuildContext context) {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset('assets/images/ic_amber_notification.svg'),
              horizontalSpace(10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notificationItem.data.body!,
                      maxLines: 2,
                      style: TextStyles.font14OffWhiteBold,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Padding(
                    //   padding: EdgeInsetsDirectional.only(top: 20.h),
                    //   child: NotificationDetailsForDriver(),
                    // ),
                  ],
                ),
              ),
            ],
          ),
          verticalSpace(8),
        ],
      ),
    );
  }
}
