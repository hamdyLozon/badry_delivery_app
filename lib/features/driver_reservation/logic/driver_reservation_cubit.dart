import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/driver_reservation/data/repo/driver_reservation_repo.dart';
import 'package:badry_flutter_app/features/driver_reservation/logic/driver_reservation_state.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/reservation_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DriverReservationCubit extends Cubit<DriverReservationState> {
  final DriverReservationRepo _driverReservationRepo;
  final TextEditingController priceController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  DriverReservationCubit(this._driverReservationRepo)
      : super(const DriverReservationState.initial());

  void emitAllDriverReservationsStates() async {
    emit(const DriverReservationState.getDriverReservationsLoading());
    final userData = await SharedPrefHelper.getUser();
    final response = await _driverReservationRepo
        .getAllDriverReservations(userData!.user!.id);
    response.when(
      success: (reservationsResponse) async {
        emit(DriverReservationState.getDriverReservationsSuccess(
            reservationsResponse));
      },
      failure: (apiErrorModel) {
        emit(
          DriverReservationState.getDriverReservationsError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  List<Reservation> checkForReservations(
      List<Reservation> reservations, ReservationStatus reservationStatus) {
    List<Reservation> filteredReservations = [];

    if (reservationStatus == ReservationStatus.all) {
      filteredReservations = reservations
          .where((r) => r.accepted == 1 || r.accepted == 4)
          .toList();
    } else if (reservationStatus == ReservationStatus.accept) {
      filteredReservations =
          reservations.where((r) => r.accepted == 1).toList();
    } else if (reservationStatus == ReservationStatus.expired) {
      filteredReservations =
          reservations.where((r) => r.accepted == 4).toList();
    }
    return filteredReservations;
  }

  String extractDate(String dateTime) {
    DateTime parsedDate = DateTime.parse(dateTime);

    return "${parsedDate.year}-${parsedDate.month.toString().padLeft(2, '0')}-${parsedDate.day.toString().padLeft(2, '0')}";
  }

  String extractTime(String dateTime) {
    DateTime parsedDate = DateTime.parse(dateTime);
    return "${parsedDate.hour.toString().padLeft(2, '0')}:${parsedDate.minute.toString().padLeft(2, '0')}:${parsedDate.second.toString().padLeft(2, '0')}";
  }
}
