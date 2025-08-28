import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/account_statement/data/model/trainer_reservation_response.dart';
import 'package:badry_flutter_app/features/account_statement/ui/widgets/trainers_reservations_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainersReservationsListBuilder extends StatelessWidget {
  final bool isTrainer;
  final TrainerReservationResponse trainerReservationResponse;
  const TrainersReservationsListBuilder(
      {super.key, required this.trainerReservationResponse, required this.isTrainer});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: trainerReservationResponse.data.length,
          itemBuilder: (context, index) {
            return TrainersReservationsItemWidget(
              isTrainer: isTrainer,
              trainerReservationData: trainerReservationResponse.data[index],
            );
          },
        ),
        Padding(
          padding:
              EdgeInsetsDirectional.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'المجموع',
                style: TextStyles.font16AmberMedium,
              ),
              Text(
                '${trainerReservationResponse.totalPrice} ريال',
                style: TextStyles.font16AmberMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
