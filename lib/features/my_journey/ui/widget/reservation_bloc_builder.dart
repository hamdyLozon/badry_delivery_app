import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_cubit.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_state.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/coming_journeys_list_builder.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/done_journeys_list_builder.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/journey_item_shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReservationBlocBuilder extends StatelessWidget {
  final bool isDoneJourney;
  const ReservationBlocBuilder({super.key, required this.isDoneJourney});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReservationCubit, ReservationState>(
      buildWhen: (previous, current) =>
          current is ReservationsLoading ||
          current is ReservationsSuccess ||
          current is ReservationsError,
      builder: (context, state) {
        return state.maybeWhen(
          getReservationsLoading: () => JourneyItemShimmerLoading(),
          getReservationsSuccess: (reservationsResponse) {
            if (isDoneJourney) {
              if (reservationsResponse.data.reservations.any(
                (reservation) => reservation.accepted == 4,
              )) {
                return DoneJourneysListBuilder(
                  reservationsResponse: reservationsResponse,
                );
              } else {
                return Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    'لا توجد حجوزات منتهية',
                    style: TextStyles.font16WhiteBold,
                  ),
                );
              }
            } else {
              if (reservationsResponse.data.reservations.any(
                (reservation) => reservation.accepted == 1,
              )) {
                return ComingJourneysListBuilder(
                  reservationsResponse: reservationsResponse,
                );
              } else {
                return Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    'لا توجد حجوزات قادمة',
                    style: TextStyles.font16WhiteBold,
                  ),
                );
              }
            }
          },
          getReservationsError: (apiErrorModel) {
            SnackBar(content: Text(apiErrorModel.getAllErrorMessages()));
            return SizedBox.shrink();
          },
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }
}
