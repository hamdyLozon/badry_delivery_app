import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/driver_client_reservations/logic/driver_client_reservation_cubit.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/row_with_two_text_widget.dart';
import 'package:badry_flutter_app/features/notifications/ui/widgets/notification_user_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriverClientReservationItemWidget extends StatelessWidget {
  final bool isDoneJourney;
  final Reservation reservation;
  const DriverClientReservationItemWidget(
      {super.key, required this.isDoneJourney, required this.reservation});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsetsDirectional.only(
        bottom: 12.h,
        start: 24.w,
        end: 24.w,
      ),
      padding: EdgeInsetsDirectional.only(
        top: 28.h,
        bottom: 20.h,
        start: 24.w,
        end: 24.w,
      ),
      decoration: BoxDecoration(
        color: ColorsManager.moreOffWhite,
        borderRadius: BorderRadius.all(
          Radius.circular(8.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              NotificationUserImageWidget(image: reservation.driver!.image!),
              horizontalSpace(12),
              Expanded(
                child: Text(
                  reservation.driver!.name!,
                  style: TextStyles.font14DarkerGrayMedium,
                ),
              ),
            ],
          ),
          verticalSpace(6),
          RowWithTwoTextWidget(
            firstText: 'العنوان : ',
            secoundText: reservation.addressText!,
          ),
          verticalSpace(6),
          RowWithTwoTextWidget(
            firstText: 'التاريخ : ',
            secoundText: context
                .read<DriverClientReservationCubit>()
                .extractDate(reservation.createdAt!),
          ),
          verticalSpace(6),
          Row(
            children: [
              Expanded(
                child: RowWithTwoTextWidget(
                  firstText: 'السعر النهائي: ',
                  secoundText: '${reservation.endPrice.toString()} ريال',
                ),
              ),
              isDoneJourney
                  ? Text(
                      'تم الانتهاء',
                      style: TextStyles.font14RedRegular,
                    )
                  : SizedBox.shrink(),
            ],
          ),
        ],
      ),
    );
  }
}
