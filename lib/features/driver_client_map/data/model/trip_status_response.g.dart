// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_status_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TripStatusResponse _$TripStatusResponseFromJson(Map<String, dynamic> json) =>
    TripStatusResponse(
      status: json['status'] as bool?,
      data: json['data'] == null
          ? null
          : TripData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TripStatusResponseToJson(TripStatusResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

TripData _$TripDataFromJson(Map<String, dynamic> json) => TripData(
      id: (json['id'] as num?)?.toInt(),
      userIdClientDriver: (json['user_id_client_driver'] as num?)?.toInt(),
      latFrom: json['lat_from'] as String?,
      lonFrom: json['lon_from'] as String?,
      latTo: json['lat_to'] as String?,
      lonTo: json['lon_to'] as String?,
      endPrice: (json['end_price'] as num?)?.toInt(),
      tripRate: (json['tripRate'] as num?)?.toInt(),
      addresstext: json['addresstext'] as String?,
      driverId: (json['driver_id'] as num?)?.toInt(),
      accepted: (json['accepted'] as num?)?.toInt(),
      payed: (json['payed'] as num?)?.toInt(),
      client: json['client'] == null
          ? null
          : UserData.fromJson(json['client'] as Map<String, dynamic>),
      driver: json['driver'] == null
          ? null
          : UserData.fromJson(json['driver'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TripDataToJson(TripData instance) => <String, dynamic>{
      'id': instance.id,
      'user_id_client_driver': instance.userIdClientDriver,
      'lat_from': instance.latFrom,
      'lon_from': instance.lonFrom,
      'lat_to': instance.latTo,
      'lon_to': instance.lonTo,
      'end_price': instance.endPrice,
      'addresstext': instance.addresstext,
      'driver_id': instance.driverId,
      'tripRate': instance.tripRate,
      'accepted': instance.accepted,
      'payed': instance.payed,
      'client': instance.client,
      'driver': instance.driver,
    };
