import 'package:json_annotation/json_annotation.dart';

part 'place_details_response.g.dart';

@JsonSerializable()
class PlaceDetailsResponse {
  final String status;
  final PlaceResult? result;

  @JsonKey(name: 'error_message')
  final String? errorMessage;

  PlaceDetailsResponse(
      {required this.result, required this.errorMessage, required this.status});

  factory PlaceDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$PlaceDetailsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PlaceDetailsResponseToJson(this);
}

@JsonSerializable()
class PlaceResult {
  final Geometry geometry;
  @JsonKey(name: 'formatted_address')
  final String formattedAddress;
  @JsonKey(name: 'place_id')
  final String placeId;

  PlaceResult(
      {required this.geometry,
      required this.formattedAddress,
      required this.placeId});

  factory PlaceResult.fromJson(Map<String, dynamic> json) =>
      _$PlaceResultFromJson(json);

  Map<String, dynamic> toJson() => _$PlaceResultToJson(this);
}

@JsonSerializable()
class Geometry {
  final Location location;

  Geometry({required this.location});

  factory Geometry.fromJson(Map<String, dynamic> json) =>
      _$GeometryFromJson(json);

  Map<String, dynamic> toJson() => _$GeometryToJson(this);
}

@JsonSerializable()
class Location {
  final double lat;
  final double lng;

  Location({required this.lat, required this.lng});

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}
