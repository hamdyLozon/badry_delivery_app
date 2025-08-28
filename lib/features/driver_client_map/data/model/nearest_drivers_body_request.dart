import 'package:json_annotation/json_annotation.dart';

part 'nearest_drivers_body_request.g.dart';

@JsonSerializable()
class NearestDriversBodyRequest {
  @JsonKey(name: 'lat_from')
  final double latFrom;

  @JsonKey(name: 'lon_from')
  final double lonFrom;

  @JsonKey(name: 'lat_to')
  final double latTo;

  @JsonKey(name: 'lon_to')
  final double lonTo;

  NearestDriversBodyRequest({
    required this.latFrom,
    required this.lonFrom,
    required this.latTo,
    required this.lonTo,
  });


  Map<String, dynamic> toJson() => _$NearestDriversBodyRequestToJson(this);
}