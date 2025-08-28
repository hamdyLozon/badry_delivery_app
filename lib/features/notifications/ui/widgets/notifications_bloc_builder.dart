import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_cubit.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_state.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/notification_item_shimmer_loading.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/notifications_list_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationsBlocBuilder extends StatelessWidget {
  final UserRole userRole;
  const NotificationsBlocBuilder({super.key, required this.userRole});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationCubit, NotificationState>(
      buildWhen: (previous, current) =>
          current is NotificationsLoading ||
          current is NotificationsSuccess ||
          current is NotificationsError,
      builder: (context, state) {
        return state.maybeWhen(
          getNotificationsLoading: () => const NotificationItemShimmer(),
          getNotificationsSuccess: (notificationsResponse) {
            if (notificationsResponse.data!.notifications!.isEmpty) {
              return Padding(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 20.h),
                child: Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    'لا يوجد اشعارات',
                    style: TextStyles.font16WhiteBold,
                  ),
                ),
              );
            }
            return NotificationsListBuilder(
              notification: notificationsResponse.data!.notifications!,
              userRole: userRole,
            );
          },
          getNotificationsError: (apiErrorModel) {
            return Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 20.h),
              child: Center(
                child: Text(
                  textAlign: TextAlign.center,
                  apiErrorModel.getAllErrorMessages(),
                  style: TextStyles.font16WhiteBold,
                ),
              ),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
