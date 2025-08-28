import 'package:badry_flutter_app/core/helper/spacing.dart';
import 'package:badry_flutter_app/core/theming/colors.dart';
import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/core/widgets/custom_button.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_cubit.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/rating_dialog.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/row_with_two_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class JourneyItemWidget extends StatelessWidget {
  final bool isDoneJourney;
  final Reservation reservation;
  const JourneyItemWidget(
      {super.key, required this.isDoneJourney, required this.reservation});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ReservationCubit>();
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
              Text(
                'أسم السائق: ',
                style: TextStyles.font14DarkerGrayMedium,
              ),
              Text(reservation.trainer!.name!,
                  style: TextStyles.font14DarkerGrayMedium),
            ],
          ),
          verticalSpace(6),
          RowWithTwoTextWidget(
            firstText: 'اليوم: ',
            secoundText: reservation.day!.day!,
          ),
          verticalSpace(6),
          RowWithTwoTextWidget(
            firstText: 'التاريخ: ',
            secoundText: cubit.extractDate(reservation.createdAt!),
          ),
          verticalSpace(6),
          RowWithTwoTextWidget(
            firstText: 'الوقت: ',
            secoundText: reservation.time!.time!,
          ),
          verticalSpace(6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
          verticalSpace(6),
          !isDoneJourney
              ? CustomButton(
                  onPressed: () {
                    cubit.emitCancelReservationStates(reservation.id!);
                  },
                  child: Text(
                    'إلغاء الحجز',
                    style: TextStyles.font14DarkGrayBold,
                  ),
                )
              : reservation.revirews == null
                  ? CustomButton(
                      elevation: 0,
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (dialogcontext) => BlocProvider.value(
                              value: context.read<ReservationCubit>(),
                              child: RatingDialog(reservation: reservation)),
                        );
                      },
                      child: Text(
                        'تقييم السائق',
                        style: TextStyles.font14DarkGrayBold,
                      ),
                    )
                  : SizedBox.shrink(),
        ],
      ),
    );
  }
}
