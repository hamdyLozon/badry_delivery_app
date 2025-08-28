import 'package:badry_flutter_app/features/driver_reservation/ui/widgets/driver_reservation_item_widget.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/reservation_status.dart';
import 'package:flutter/material.dart';

class DriverReservaionListBuilder extends StatelessWidget {
  final List<Reservation> reservations;
  final ReservationStatus reservationStatus;
  const DriverReservaionListBuilder(
      {super.key, required this.reservations, required this.reservationStatus});

  @override
  Widget build(BuildContext context) {
    List<Reservation> filteredReservations = [];

    for (var reservation in reservations) {
      if (reservationStatus == ReservationStatus.all) {
        if (reservation.accepted == 1 || reservation.accepted == 4) {
          filteredReservations.add(reservation);
        }
      } else {
        if (reservation.accepted == reservationStatus.value) {
          filteredReservations.add(reservation);
        }
      }
    }

    return ListView.builder(
      itemCount: filteredReservations.length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final reservation = filteredReservations[index];
        final status = (reservation.accepted == 1)
            ? ReservationStatus.accept
            : ReservationStatus.expired;

        return DriverReservationItemWidget(
          reservation: reservation,
          reservationStatus: reservationStatus == ReservationStatus.all
              ? status
              : reservationStatus,
        );
      },
    );
  }
}
