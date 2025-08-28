// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_reservation_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrainerReservationResponse _$TrainerReservationResponseFromJson(
        Map<String, dynamic> json) =>
    TrainerReservationResponse(
      totalPrice: (json['total_price'] as num).toInt(),
      data: (json['data'] as List<dynamic>)
          .map(
              (e) => TrainerReservationData.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$TrainerReservationResponseToJson(
        TrainerReservationResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'total_price': instance.totalPrice,
      'data': instance.data,
    };

TrainerReservationData _$TrainerReservationDataFromJson(
        Map<String, dynamic> json) =>
    TrainerReservationData(
      (json['total_price'] as num).toInt(),
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$TrainerReservationDataToJson(
        TrainerReservationData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'total_price': instance.totalPrice,
    };
