import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/driver_client_reservations/data/repo/driver_client_reservations_repo.dart';
import 'package:badry_flutter_app/features/driver_client_reservations/logic/driver_client_reservation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DriverClientReservationCubit extends Cubit<DriverClientReservationState> {
  final DriverClientReservationsRepo _driverClientReservationsRepo;
  DriverClientReservationCubit(this._driverClientReservationsRepo)
      : super(const DriverClientReservationState.initial());

  void emitAllReservationsStates() async {
    emit(const DriverClientReservationState.getReservationsLoading());
    final userData = await SharedPrefHelper.getUser();
    final response =
        await _driverClientReservationsRepo.getAllDriverClientReservations(userData!.user!.id);
    response.when(
      success: (reservationsResponse) async {
        emit(DriverClientReservationState.getReservationsSuccess(reservationsResponse));
      },
      failure: (apiErrorModel) {
        emit(
          DriverClientReservationState.getReservationsError(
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
