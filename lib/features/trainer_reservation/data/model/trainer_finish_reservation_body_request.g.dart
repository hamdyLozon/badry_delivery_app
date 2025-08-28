// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_finish_reservation_body_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrainerFinishReservationBodyRequest
    _$TrainerFinishReservationBodyRequestFromJson(Map<String, dynamic> json) =>
        TrainerFinishReservationBodyRequest(
          endPrice: (json['end_price'] as num).toInt(),
        );

Map<String, dynamic> _$TrainerFinishReservationBodyRequestToJson(
        TrainerFinishReservationBodyRequest instance) =>
    <String, dynamic>{
      'end_price': instance.endPrice,
    };
