import 'package:badry_flutter_app/core/theming/styles.dart';
import 'package:badry_flutter_app/features/driver_reservation/logic/driver_reservation_cubit.dart';
import 'package:badry_flutter_app/features/driver_reservation/logic/driver_reservation_state.dart';
import 'package:badry_flutter_app/features/driver_reservation/ui/widgets/driver_reservaion_list_builder.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/journey_item_shimmer_loading.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/reservation_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DriverReservationBlocBuilder extends StatelessWidget {
  final ReservationStatus reservationStatus;
  const DriverReservationBlocBuilder(
      {super.key, required this.reservationStatus});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DriverReservationCubit, DriverReservationState>(
      buildWhen: (previous, current) =>
          current is DriverReservationsSuccess ||
          current is DriverReservationsError,
      builder: (context, state) {
        return state.maybeWhen(
          getDriverReservationsLoading: () => JourneyItemShimmerLoading(),
          getDriverReservationsSuccess: (driverReservationResponse) {
            if (context
                .read<DriverReservationCubit>()
                .checkForReservations(
                    driverReservationResponse.data.reservations,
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
            return DriverReservaionListBuilder(
              reservations: driverReservationResponse.data.reservations,
              reservationStatus: reservationStatus,
            );
          },
          getDriverReservationsError: (apiErrorModel) {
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
