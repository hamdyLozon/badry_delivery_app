import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:badry_flutter_app/core/networking/api_error_model.dart';
import 'package:badry_flutter_app/features/notifications/data/model/notifications_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_state.freezed.dart';

@freezed
class NotificationState with _$NotificationState {
  const factory NotificationState.initial() = Initial;
  // get All Notification
  const factory NotificationState.getNotificationsLoading() =
      NotificationsLoading;
  const factory NotificationState.getNotificationsSuccess(
      NotificationsResponse notificationsResponse) = NotificationsSuccess;
  const factory NotificationState.getNotificationsError(
      ApiErrorModel apiErrorModel) = NotificationsError;
      
  // accept reservation
  const factory NotificationState.acceptReservationLoading() =
      AcceptReservationLoading;
  const factory NotificationState.acceptReservationSuccess(
          BaseResponse acceptReservationsResponse) =
      AcceptReservationSuccess;
  const factory NotificationState.acceptReservationError(
      ApiErrorModel apiErrorModel) = AcceptReservationError;

  // unaccept reservation
  const factory NotificationState.unacceptReservationLoading() =
      UnacceptReservationLoading;
  const factory NotificationState.unacceptReservationSuccess(
          BaseResponse unacceptReservationsResponse) =
      UnacceptReservationSuccess;
  const factory NotificationState.unacceptReservationError(
      ApiErrorModel apiErrorModel) = UnacceptReservationError;
}
