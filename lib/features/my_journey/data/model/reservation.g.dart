// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Reservation _$ReservationFromJson(Map<String, dynamic> json) => Reservation(
      json['created_at'] as String?,
      json['client'] == null
          ? null
          : UserData.fromJson(json['client'] as Map<String, dynamic>),
      json['real_date'] as String?,
      id: (json['id'] as num?)?.toInt(),
      trainerId: (json['trainer_id'] as num?)?.toInt(),
      clientId: (json['client_id'] as num?)?.toInt(),
      dayId: (json['day_id'] as num?)?.toInt(),
      dailyScheduleId: (json['daily_schedule_id'] as num?)?.toInt(),
      accepted: (json['accepted'] as num?)?.toInt(),
      payed: (json['payed'] as num?)?.toInt(),
      pickupTime: json['pickup_time'] as String?,
      notificationSent: (json['notification_sent'] as num?)?.toInt(),
      priceHour: (json['price_hour'] as num?)?.toInt(),
      endPrice: (json['end_price'] as num?)?.toInt(),
      trainer: json['trainer'] == null
          ? null
          : UserData.fromJson(json['trainer'] as Map<String, dynamic>),
      day: json['day'] == null
          ? null
          : DaysAndTimeData.fromJson(json['day'] as Map<String, dynamic>),
      addressText: json['addresstext'] as String?,
      driver: json['driver'] == null
          ? null
          : UserData.fromJson(json['driver'] as Map<String, dynamic>),
      time: json['time'] == null
          ? null
          : DaysAndTimeData.fromJson(json['time'] as Map<String, dynamic>),
      revirews: json['revirews'],
    );

Map<String, dynamic> _$ReservationToJson(Reservation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'trainer_id': instance.trainerId,
      'client_id': instance.clientId,
      'day_id': instance.dayId,
      'daily_schedule_id': instance.dailyScheduleId,
      'accepted': instance.accepted,
      'payed': instance.payed,
      'pickup_time': instance.pickupTime,
      'notification_sent': instance.notificationSent,
      'price_hour': instance.priceHour,
      'end_price': instance.endPrice,
      'created_at': instance.createdAt,
      'real_date': instance.realDate,
      'trainer': instance.trainer,
      'driver': instance.driver,
      'addresstext': instance.addressText,
      'client': instance.client,
      'day': instance.day,
      'time': instance.time,
      'revirews': instance.revirews,
    };
