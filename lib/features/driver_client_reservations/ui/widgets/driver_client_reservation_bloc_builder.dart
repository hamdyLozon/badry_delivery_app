import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/driver_client_reservations/logic/driver_client_reservation_cubit.dart';
import 'package:badry_flutter_app/features/driver_client_reservations/logic/driver_client_reservation_state.dart';
import 'package:badry_flutter_app/features/driver_client_reservations/ui/widgets/driver_client_finish_reservations_list_builder.dart';
import 'package:badry_flutter_app/features/driver_client_reservations/ui/widgets/driver_client_pending_reservations_list_builder.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/journey_item_shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DriverClientReservationBlocBuilder extends StatelessWidget {
  final bool isDoneJourney;
  const DriverClientReservationBlocBuilder(
      {super.key, required this.isDoneJourney});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DriverClientReservationCubit,
        DriverClientReservationState>(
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
                return DriverClientFinishReservationsListBuilder(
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
                return DriverClientPendingReservationsListBuilder(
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
