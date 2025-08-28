// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_trainer_reservations_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminTrainerReservationsResponse _$AdminTrainerReservationsResponseFromJson(
        Map<String, dynamic> json) =>
    AdminTrainerReservationsResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: AdminTrainerReservationsList.fromJson(
          json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AdminTrainerReservationsResponseToJson(
        AdminTrainerReservationsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

AdminTrainerReservationsList _$AdminTrainerReservationsListFromJson(
        Map<String, dynamic> json) =>
    AdminTrainerReservationsList(
      bookingClientTrainerData: (json['BookingClientTrainer'] as List<dynamic>)
          .map((e) => Reservation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AdminTrainerReservationsListToJson(
        AdminTrainerReservationsList instance) =>
    <String, dynamic>{
      'BookingClientTrainer': instance.bookingClientTrainerData,
    };
