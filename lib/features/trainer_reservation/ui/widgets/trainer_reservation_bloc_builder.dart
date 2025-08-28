import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/journey_item_shimmer_loading.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/reservation_status.dart';
import 'package:badry_flutter_app/features/trainer_reservation/logic/trainer_reservation_cubit.dart';
import 'package:badry_flutter_app/features/trainer_reservation/logic/trainer_reservation_state.dart';
import 'package:badry_flutter_app/features/trainer_reservation/ui/widgets/reservaion_list_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerReservationBlocBuilder extends StatelessWidget {
  final ReservationStatus reservationStatus;
  const TrainerReservationBlocBuilder(
      {super.key, required this.reservationStatus});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrainerReservationCubit, TrainerReservationState>(
      buildWhen: (previous, current) =>
          current is TrainerReservationsLoading ||
          current is TrainerReservationsSuccess ||
          current is TrainerReservationsError,
      builder: (context, state) {
        return state.maybeWhen(
          getTrainerReservationsLoading: () => JourneyItemShimmerLoading(),
          getTrainerReservationsSuccess: (trainerReservationResponse) {
            if (context
                .read<TrainerReservationCubit>()
                .checkForReservations(
                    trainerReservationResponse.data.reservations,
                    reservationStatus)
                .isEmpty) {
              return Padding(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 20.h),
                child: Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    'لا يوجد حجوزات',
                    style: TextStyles.font16WhiteBold,
                  ),
                ),
              );
            }
            return ReservaionListBuilder(
              reservations: trainerReservationResponse.data.reservations,
              reservationStatus: reservationStatus,
            );
          },
          getTrainerReservationsError: (apiErrorModel) {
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
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }
}
