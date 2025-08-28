import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/notifications/data/model/notifications_response.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_cubit.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/notification_accept_refuse_buttons_widget.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/notification_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class NotificationItemWidget extends StatelessWidget {
  final NotificationItem notificationItem;
  final UserRole userRole;
  //final bool isPaymentDone;
  const NotificationItemWidget(
      {super.key, required this.notificationItem, required this.userRole});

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
                    Padding(
                      padding: EdgeInsetsDirectional.only(top: 20.h),
                      child: RowWithImageAndThreeText(
                          notificationItem: notificationItem),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //NotificationUserImageWidget(),
              //horizontalSpace(10),
              // Padding(
              //   padding: EdgeInsetsDirectional.only(top: 20.h),
              //   child: RowWithImageAndThreeText(
              //       notificationItem: notificationItem),
              // ),
            ],
          ),
          notificationItem.data.accepted != null &&
                  notificationItem.data.accepted == 0 &&
                  notificationItem.data.bookingId != null
              ? userRole == UserRole.trainer
                  ? Column(
                      children: [
                        verticalSpace(12),
                        Container(
                          color: ColorsManager.mediumLightGray,
                          width: double.infinity,
                          height: 1,
                        ),
                        verticalSpace(12),
                        NotificationAcceptRefuseButtonsWidget(
                          onPressedAccept: () {
                            context
                                .read<NotificationCubit>()
                                .emitAcceptBookingTrainerClientStates(
                                    notificationItem.data.bookingId!,
                                    notificationItem.id!);
                          },
                          onPressedRefuse: () {
                            context
                                .read<NotificationCubit>()
                                .emitUnacceptBookingTrainerClientStates(
                                    notificationItem.data.bookingId!,
                                    notificationItem.id!);
                          },
                          acceptText: 'قبول',
                          refuseText: 'رفض',
                        ),
                      ],
                    )
                  : SizedBox.shrink()
              : SizedBox.shrink(),
          //verticalSpace(10),
          // !isPaymentDone
          //     ? Column(
          //         children: [
          //           Container(
          //             color: Colors.white.withValues(alpha: 0.4),
          //             width: double.infinity,
          //             height: 1,
          //           ),
          //           verticalSpace(10),
          //           Row(
          //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //             children: [
          //               RichText(
          //                 text: TextSpan(
          //                   children: [
          //                     TextSpan(
          //                       text: 'السعر : ',
          //                       style: TextStyles.font14SilverGrayBold,
          //                     ),
          //                     TextSpan(
          //                       text: '20 ريال',
          //                       style: TextStyles.font14AmberBold,
          //                     ),
          //                   ],
          //                 ),
          //               ),
          //               CustomButton(
          //                 minWidth: 100.w,
          //                 height: 40.h,
          //                 onPressed: () {},
          //                 child: Text(
          //                   'ادفع',
          //                   style: TextStyles.font16DarkGrayBold,
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ],
          //       )
          //     : SizedBox.shrink(),
          verticalSpace(8),
        ],
      ),
    );
  }
}
