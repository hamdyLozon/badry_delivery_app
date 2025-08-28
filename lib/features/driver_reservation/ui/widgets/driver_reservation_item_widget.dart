import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/driver_reservation/logic/driver_reservation_cubit.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/notification_user_image_widget.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/reservation_status.dart';
import 'package:badry_flutter_app/features/trainer_reservation/ui/widgets/finish_reservation_Dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriverReservationItemWidget extends StatelessWidget {
  final ReservationStatus reservationStatus;
  final Reservation reservation;

  const DriverReservationItemWidget({
    super.key,
    required this.reservationStatus,
    required this.reservation,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DriverReservationCubit>();
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: ColorsManager.moreOffWhite,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// الصورة والاسم
          Row(
            children: [
              NotificationUserImageWidget(image: reservation.client!.image!),
              horizontalSpace(12),
              Expanded(
                child: Text(
                  reservation.client!.name!,
                  style: TextStyles.font14DarkerGrayMedium,
                ),
              ),
            ],
          ),

          verticalSpace(16),

          /// time
          Text(
            'الوقت: ${cubit.extractTime(reservation.createdAt!)}',
            style: TextStyles.font14DeepGrayRegular,
          ),
          verticalSpace(8),
          /// address
          Text(
            'العنوان: ${reservation.addressText!}',
            style: TextStyles.font14DeepGrayRegular,
          ),
          verticalSpace(8),

          /// start date
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'البداية: ',
                  style: TextStyles.font14DeepGrayRegular,
                ),
                TextSpan(
                  text: cubit.extractDate(reservation.createdAt!),
                  style: TextStyles.font14DeepGrayRegular,
                ),
              ],
            ),
          ),
          verticalSpace(8),

          /// الانتهاء (إذا كانت منتهية)
          if (reservationStatus == ReservationStatus.expired) ...[
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'السعر : ',
                    style: TextStyles.font14RedRegular,
                  ),
                  TextSpan(
                    text: '${reservation.endPrice} ريال',
                    style: TextStyles.font14DeepGrayRegular,
                  ),
                ],
              ),
            ),
            verticalSpace(12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('تم الدفع', style: TextStyles.font14RedRegular),
                Text('تم انتهاء الرحلة',
                    style: TextStyles.font14DeepGrayRegular),
              ],
            ),
          ],
        ],
      ),
    );
  }

  void showFinishDialog(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Finish Reservation',
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return const SizedBox.shrink();
      },
      transitionBuilder: (_, anim1, anim2, child) {
        return FinishReservationDialog(
          context: context,
          anim1: anim1,
          reservation: reservation,
        );
      },
    );
  }
}
