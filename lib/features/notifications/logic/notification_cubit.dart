import 'package:badry_flutter_app/core/helper/constant_size.dart';
import 'package:badry_flutter_app/core/helper/shared_pref_helper.dart';
import 'package:badry_flutter_app/features/auth/data/model/user_role.dart';
import 'package:badry_flutter_app/features/notifications/data/repo/notification_repo.dart';
import 'package:badry_flutter_app/features/notifications/logic/notification_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final NotificationRepo _notificationRepo;

  NotificationCubit(this._notificationRepo)
      : super(const NotificationState.initial());

  void emitNotificationsStates() async {
    emit(const NotificationState.getNotificationsLoading());
    final roleNumber = await SharedPrefHelper.getInt(SharedPrefKeys.role);
    final response = await _notificationRepo.getAllNotifications(roleNumber);

    response.when(
      success: (notificationsResponse) {
        emit(NotificationState.getNotificationsSuccess(notificationsResponse));
      },
      failure: (apiErrorModel) {
        emit(NotificationState.getNotificationsError(apiErrorModel));
      },
    );
  }

  void emitAcceptBookingTrainerClientStates(int reservationId,String notificationId) async {
    emit(const NotificationState.acceptReservationLoading());

    final response =
        await _notificationRepo.acceptBookingTrainerClient(reservationId,notificationId);

    response.when(
      success: (notificationsResponse) {
        emit(NotificationState.acceptReservationSuccess(notificationsResponse));
        emitNotificationsStates();
      },
      failure: (apiErrorModel) {
        emit(NotificationState.acceptReservationError(apiErrorModel));
      },
    );
  }

  void emitUnacceptBookingTrainerClientStates(int reservationId,String notificationId) async {
    emit(const NotificationState.unacceptReservationLoading());

    final response =
        await _notificationRepo.unacceptBookingTrainerClient(reservationId,notificationId);

    response.when(
      success: (notificationsResponse) {
        emit(NotificationState.unacceptReservationSuccess(
            notificationsResponse));
        emitNotificationsStates();
      },
      failure: (apiErrorModel) {
        emit(NotificationState.unacceptReservationError(apiErrorModel));
      },
    );
  }

  String extractDate(String dateTime) {
    DateTime parsedDate = DateTime.parse(dateTime);

    return "${parsedDate.year}-${parsedDate.month.toString().padLeft(2, '0')}-${parsedDate.day.toString().padLeft(2, '0')}";
  }

  Future<UserRole> getUserRole() async {
    final userRole = await SharedPrefHelper.getInt(SharedPrefKeys.role);
    return UserRole.mapRole(
      userRole,
    );
  }
}
