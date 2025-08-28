import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/notifications/data/model/notifications_response.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/notification_item_for_driver_widget.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/notification_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationsListBuilder extends StatelessWidget {
  final List<NotificationItem> notification;
  final UserRole userRole;
  const NotificationsListBuilder(
      {super.key, required this.notification, required this.userRole});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: notification.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsetsDirectional.only(top: 16.h),
          child: GestureDetector(
            onTap: () {
              // if (userRole == UserRole.admin) {
              //   context.pushNamed(
              //     Routes.bookingScreen,
              //     arguments: {
              //       ConstantString.nearestTrainers:
              //           notification[index].data.userId
              //     },
              //   );
              // }
            },
            child: userRole == UserRole.driver
                ? NotificationItemForDriverWidget(
                    notificationItem: notification[index],
                  )
                : NotificationItemWidget(
                    //isPaymentDone: false,
                    userRole: userRole,
                    notificationItem: notification[index],
                  ),
          ),
        );
      },
    );
  }
}
