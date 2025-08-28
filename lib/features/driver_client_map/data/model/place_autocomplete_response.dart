import 'package:json_annotation/json_annotation.dart';

part 'place_autocomplete_response.g.dart';

@JsonSerializable()
class PlaceAutocompleteResponse{
  final List<PlacePrediction> predictions;
  @JsonKey(name: 'error_message')
  final String? errorMessage;

  PlaceAutocompleteResponse({
    required this.predictions,
    required this.errorMessage
  });

  factory PlaceAutocompleteResponse.fromJson(Map<String, dynamic> json) =>
      _$PlaceAutocompleteResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PlaceAutocompleteResponseToJson(this);
}

@JsonSerializable()
class PlacePrediction {
  final String description;

  @JsonKey(name: 'place_id')
  final String placeId;

  PlacePrediction({
    required this.description,
    required this.placeId,
  });

  factory PlacePrediction.fromJson(Map<String, dynamic> json) =>
      _$PlacePredictionFromJson(json);

  Map<String, dynamic> toJson() => _$PlacePredictionToJson(this);
}