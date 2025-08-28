// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservations_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReservationsResponse _$ReservationsResponseFromJson(
        Map<String, dynamic> json) =>
    ReservationsResponse(
      status: json['status'] as bool,
      message: json['message'] as String,
      data: ReservationsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReservationsResponseToJson(
        ReservationsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

ReservationsData _$ReservationsDataFromJson(Map<String, dynamic> json) =>
    ReservationsData(
      reservations: (json['reservations'] as List<dynamic>)
          .map((e) => Reservation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReservationsDataToJson(ReservationsData instance) =>
    <String, dynamic>{
      'reservations': instance.reservations,
    };
