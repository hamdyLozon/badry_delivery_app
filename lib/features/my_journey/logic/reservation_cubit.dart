import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/reservation.dart';
import 'package:badry_flutter_app/features/my_journey/data/model/review_body_request.dart';
import 'package:badry_flutter_app/features/my_journey/data/repo/reservations_repo.dart';
import 'package:badry_flutter_app/features/my_journey/logic/reservation_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReservationCubit extends Cubit<ReservationState> {
  final ReservationsRepo _reservationsRepo;
  ReservationCubit(this._reservationsRepo)
      : super(const ReservationState.initial());

  final TextEditingController commentController = TextEditingController();
  int starsNumber = 0;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void emitAllReservationsStates() async {
    emit(const ReservationState.getReservationsLoading());
    final userData = await SharedPrefHelper.getUser();
    final response =
        await _reservationsRepo.getAllClientReservations(userData!.user!.id);
    response.when(
      success: (reservationsResponse) async {
        emit(ReservationState.getReservationsSuccess(reservationsResponse));
      },
      failure: (apiErrorModel) {
        emit(
          ReservationState.getReservationsError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitCancelReservationStates(int reservationId) async {
    emit(const ReservationState.cancelReservationLoading());
    final response = await _reservationsRepo.cancelReservation(reservationId);
    response.when(
      success: (reservationsResponse) async {
        emit(ReservationState.cancelReservationSuccess(reservationsResponse));
        emitAllReservationsStates();
      },
      failure: (apiErrorModel) {
        emit(
          ReservationState.cancelReservationError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  void emitReviewTrainerClientStates(Reservation reservation) async {
    emit(const ReservationState.reviewTrainerClientLoading());
    final response = await _reservationsRepo.reviewTrainerClient(
        reservation.id!,
        ReviewBodyRequest(
            clientId: reservation.clientId!,
            starsNumber: starsNumber,
            note: commentController.text,
            targetId: reservation.trainerId!,
            targetKeyName: 'trainer_id'));
    response.when(
      success: (reservationsResponse) async {
        emit(ReservationState.reviewTrainerClientSuccess(reservationsResponse));
        emitAllReservationsStates();
      },
      failure: (apiErrorModel) {
        emit(
          ReservationState.reviewTrainerClientError(
            apiErrorModel,
          ),
        );
      },
    );
  }

  String extractDate(String dateTime) {
    DateTime parsedDate = DateTime.parse(dateTime);

    return "${parsedDate.year}-${parsedDate.month.toString().padLeft(2, '0')}-${parsedDate.day.toString().padLeft(2, '0')}";
  }
}
