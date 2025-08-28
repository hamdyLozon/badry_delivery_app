import 'package:badry_flutter_app/features/driver_client_reservations/ui/widgets/driver_client_reservation_item_widget.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservations_response.dart';
import 'package:badry_flutter_app/features/my_journey/ui/widget/reservation_cancel_bloc_listener.dart';
import 'package:flutter/material.dart';

class DriverClientPendingReservationsListBuilder extends StatelessWidget {
  final ReservationsResponse reservationsResponse;
  const DriverClientPendingReservationsListBuilder(
      {super.key, required this.reservationsResponse});

  @override
  Widget build(BuildContext context) {
    return ReservationCancelBlocListener(
      child: ListView.builder(
        itemCount: reservationsResponse.data.reservations.length,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          if (reservationsResponse.data.reservations[index].accepted == 1) {
            return DriverClientReservationItemWidget(
              reservation: reservationsResponse.data.reservations[index],
              isDoneJourney: false,
            );
          } else {
            return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
