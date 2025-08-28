import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_cubit.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/accept_reservation_bloc_listener.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/notification_item_shimmer_loading.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/notifications_bloc_builder.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/unaccept_reservation_bloc_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: context.read<NotificationCubit>().getUserRole(),
      builder: (context, snapshot) {
        final userRole = snapshot.data;
        if (userRole == null) {
          return NotificationItemShimmer();
        }
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: Text(
              'الاشعارات',
              style: TextStyles.font18CloudGrayBold,
            ),
            backgroundColor: ColorsManager.darkerGray,
          ),
          body: Column(
            children: [
              Expanded(
                child: NotificationsBlocBuilder(
                  userRole: userRole,
                ),
              ),
              AcceptReservationBlocListener(),
              UnacceptReservationBlocListener(),
            ],
          ),
        );
      },
    );
  }
}
