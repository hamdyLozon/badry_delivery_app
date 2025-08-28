import 'package:freezed_annotation/freezed_annotation.dart';

part 'save_location_body_request.g.dart';

@JsonSerializable()
class SaveLocationBodyRequest {
  @JsonKey(name: 'Latitude')
  final double latitude;
  @JsonKey(name: 'Longitude')
  final double longitude;

  SaveLocationBodyRequest({
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() => _$SaveLocationBodyRequestToJson(this);
}
