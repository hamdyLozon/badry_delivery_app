// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'directions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DirectionsResponse _$DirectionsResponseFromJson(Map<String, dynamic> json) =>
    DirectionsResponse(
      status: json['status'] as String,
      errorMessage: json['error_message'] as String?,
      routes: (json['routes'] as List<dynamic>)
          .map((e) => RouteModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DirectionsResponseToJson(DirectionsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'error_message': instance.errorMessage,
      'routes': instance.routes,
    };

RouteModel _$RouteModelFromJson(Map<String, dynamic> json) => RouteModel(
      overviewPolyline: json['overview_polyline'] == null
          ? null
          : PolylineModel.fromJson(
              json['overview_polyline'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RouteModelToJson(RouteModel instance) =>
    <String, dynamic>{
      'overview_polyline': instance.overviewPolyline,
    };

PolylineModel _$PolylineModelFromJson(Map<String, dynamic> json) =>
    PolylineModel(
      points: json['points'] as String,
    );

Map<String, dynamic> _$PolylineModelToJson(PolylineModel instance) =>
    <String, dynamic>{
      'points': instance.points,
    };
