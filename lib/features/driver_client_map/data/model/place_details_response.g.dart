// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_details_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaceDetailsResponse _$PlaceDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    PlaceDetailsResponse(
      result: json['result'] == null
          ? null
          : PlaceResult.fromJson(json['result'] as Map<String, dynamic>),
      errorMessage: json['error_message'] as String?,
      status: json['status'] as String,
    );

Map<String, dynamic> _$PlaceDetailsResponseToJson(
        PlaceDetailsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'result': instance.result,
      'error_message': instance.errorMessage,
    };

PlaceResult _$PlaceResultFromJson(Map<String, dynamic> json) => PlaceResult(
      geometry: Geometry.fromJson(json['geometry'] as Map<String, dynamic>),
      formattedAddress: json['formatted_address'] as String,
      placeId: json['place_id'] as String,
    );

Map<String, dynamic> _$PlaceResultToJson(PlaceResult instance) =>
    <String, dynamic>{
      'geometry': instance.geometry,
      'formatted_address': instance.formattedAddress,
      'place_id': instance.placeId,
    };

Geometry _$GeometryFromJson(Map<String, dynamic> json) => Geometry(
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GeometryToJson(Geometry instance) => <String, dynamic>{
      'location': instance.location,
    };

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
    };
