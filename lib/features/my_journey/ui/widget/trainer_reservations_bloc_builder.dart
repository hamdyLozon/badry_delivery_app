import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_cubit.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_state.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/journey_item_shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TrainerReservationsBlocBuilder extends StatelessWidget {
  const TrainerReservationsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReservationCubit, ReservationState>(
      buildWhen: (previous, current) =>
          current is TrainerReservationsLoading ||
          current is TrainerReservationsSuccess ||
          current is TrainerReservationsError,
      builder: (context, state) {
        return state.maybeWhen(
          getTrainerReservationsLoading: () =>
              const JourneyItemShimmerLoading(),
          getTrainerReservationsSuccess: (notificationsResponse) {
            return Container();
          },
          getTrainerReservationsError: (apiErrorModel) {
            return Center(
              child: Text(
                apiErrorModel.getAllErrorMessages(),
                style: TextStyles.font16WhiteBold,
              ),
            );
          },
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
