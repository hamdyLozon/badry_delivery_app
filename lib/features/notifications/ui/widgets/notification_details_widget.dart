import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/notifications/data/model/notifications_response.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RowWithImageAndThreeText extends StatelessWidget {
  final NotificationItem notificationItem;
  const RowWithImageAndThreeText({super.key, required this.notificationItem});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        notificationItem.data.time != null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notificationItem.data.clientName ?? '',
                    style: TextStyles.font14OfLightSilverMedium,
                  ),
                  Text(
                    notificationItem.data.dayName ?? '',
                    style: TextStyles.font14OfLightSilverMedium,
                  ),
                  Text(
                    notificationItem.data.time ?? '',
                    style: TextStyles.font14OfLightSilverMedium,
                  ),
                ],
              )
            : SizedBox.shrink(),
        Text(
          context
              .read<NotificationCubit>()
              .extractDate(notificationItem.createdAt!),
          style: TextStyles.font14OfLightSilverMedium,
        ),
      ],
    );
  }
}
