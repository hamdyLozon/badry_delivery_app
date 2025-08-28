// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_statment_account_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrainerStatmentAccountResponse _$TrainerStatmentAccountResponseFromJson(
        Map<String, dynamic> json) =>
    TrainerStatmentAccountResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      totalPrice: (json['total_price'] as num).toInt(),
      commissionPercentage: (json['commission_percentage'] as num?)?.toInt(),
      trainerBalance: (json['trainer_balance'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              TrainerStatmentAccountData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TrainerStatmentAccountResponseToJson(
        TrainerStatmentAccountResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'total_price': instance.totalPrice,
      'commission_percentage': instance.commissionPercentage,
      'trainer_balance': instance.trainerBalance,
      'data': instance.data,
    };

TrainerStatmentAccountData _$TrainerStatmentAccountDataFromJson(
        Map<String, dynamic> json) =>
    TrainerStatmentAccountData(
      clientName: json['client_name'] as String?,
      date: json['date'] as String?,
      time: json['time'] as String?,
      priceHour: (json['price_hour'] as num?)?.toInt(),
      pickupTime: json['pickup_time'] as String?,
      endPrice: (json['end_price'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TrainerStatmentAccountDataToJson(
        TrainerStatmentAccountData instance) =>
    <String, dynamic>{
      'client_name': instance.clientName,
      'date': instance.date,
      'time': instance.time,
      'price_hour': instance.priceHour,
      'pickup_time': instance.pickupTime,
      'end_price': instance.endPrice,
    };
