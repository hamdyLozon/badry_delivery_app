// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_location_body_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveLocationBodyRequest _$SaveLocationBodyRequestFromJson(
        Map<String, dynamic> json) =>
    SaveLocationBodyRequest(
      latitude: (json['Latitude'] as num).toDouble(),
      longitude: (json['Longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$SaveLocationBodyRequestToJson(
        SaveLocationBodyRequest instance) =>
    <String, dynamic>{
      'Latitude': instance.latitude,
      'Longitude': instance.longitude,
    };
