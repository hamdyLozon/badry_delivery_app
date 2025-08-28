import 'package:json_annotation/json_annotation.dart';

part 'directions_response.g.dart';

@JsonSerializable()
class DirectionsResponse {
  final String status;

  @JsonKey(name: 'error_message')
  final String? errorMessage;

  final List<RouteModel> routes;

  DirectionsResponse({
    required this.status,
    this.errorMessage,
    required this.routes,
  });

  factory DirectionsResponse.fromJson(Map<String, dynamic> json) =>
      _$DirectionsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DirectionsResponseToJson(this);
}

@JsonSerializable()
class RouteModel {
  @JsonKey(name: 'overview_polyline')
  final PolylineModel? overviewPolyline;

  RouteModel({this.overviewPolyline});

  factory RouteModel.fromJson(Map<String, dynamic> json) =>
      _$RouteModelFromJson(json);

  Map<String, dynamic> toJson() => _$RouteModelToJson(this);
}

@JsonSerializable()
class PolylineModel {
  final String points;

  PolylineModel({required this.points});

  factory PolylineModel.fromJson(Map<String, dynamic> json) =>
      _$PolylineModelFromJson(json);

  Map<String, dynamic> toJson() => _$PolylineModelToJson(this);
}