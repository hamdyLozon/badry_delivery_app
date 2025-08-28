// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nearest_drivers_body_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NearestDriversBodyRequest _$NearestDriversBodyRequestFromJson(
        Map<String, dynamic> json) =>
    NearestDriversBodyRequest(
      latFrom: (json['lat_from'] as num).toDouble(),
      lonFrom: (json['lon_from'] as num).toDouble(),
      latTo: (json['lat_to'] as num).toDouble(),
      lonTo: (json['lon_to'] as num).toDouble(),
    );

Map<String, dynamic> _$NearestDriversBodyRequestToJson(
        NearestDriversBodyRequest instance) =>
    <String, dynamic>{
      'lat_from': instance.latFrom,
      'lon_from': instance.lonFrom,
      'lat_to': instance.latTo,
      'lon_to': instance.lonTo,
    };
