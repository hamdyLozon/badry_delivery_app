import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/reservation_status.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/model/trainer_finish_reservation_body_request.dart';
import 'package:badry_flutter_app/features/trainer_reservation/data/repo/trainer_reservation_repo.dart';
import 'package:badry_flutter_app/features/trainer_reservation/logic/trainer_reservation_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TrainerReservationCubit extends Cubit<TrainerReservationState> {
  final TrainerReservationRepo _trainerReservationRepo;
  final TextEditingController priceController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  TrainerReservationCubit(this._trainerReservationRepo)
      : super(const TrainerReservationState.initial());

  void emitCancelReservationStates(int reservationId) async {
    emit(const TrainerReservationState.cancelReservationLoading());
    final response =
        await _trainerReservationRepo.cancelReservation(reservationId);
    response.when(
      success: (reservationsResponse) async {
        emit(TrainerReservationState.cancelReservationSuccess(
            reservationsResponse));
        // get all reservation again
        emitAllTrainerReservationsStates();
      },
      failure: (apiErrorModel) {
        emit(
          TrainerReservationState.cancelReservationError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitFinishReservationStates(
      int reservationId,
      TrainerFinishReservationBodyRequest
          trainerFinishReservationBodyRequest) async {
    emit(const TrainerReservationState.finishReservationLoading());
    final response = await _trainerReservationRepo.finishReservation(
        reservationId, trainerFinishReservationBodyRequest);
    response.when(
      success: (reservationsResponse) async {
        emit(TrainerReservationState.finishReservationSuccess(
            reservationsResponse));
        // get all reservation again
        emitAllTrainerReservationsStates();
      },
      failure: (apiErrorModel) {
        emit(
          TrainerReservationState.finishReservationError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitAllTrainerReservationsStates() async {
    emit(const TrainerReservationState.getTrainerReservationsLoading());
    final userData = await SharedPrefHelper.getUser();
    final response = await _trainerReservationRepo
        .getAllTrainerReservations(userData!.user!.id);
    response.when(
      success: (reservationsResponse) async {
        emit(TrainerReservationState.getTrainerReservationsSuccess(
            reservationsResponse));
      },
      failure: (apiErrorModel) {
        emit(
          TrainerReservationState.getTrainerReservationsError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  List<Reservation> checkForReservations(List<Reservation> reservations,ReservationStatus reservationStatus) {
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
}
