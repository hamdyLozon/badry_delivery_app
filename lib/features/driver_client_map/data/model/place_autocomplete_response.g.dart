// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_autocomplete_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaceAutocompleteResponse _$PlaceAutocompleteResponseFromJson(
        Map<String, dynamic> json) =>
    PlaceAutocompleteResponse(
      predictions: (json['predictions'] as List<dynamic>)
          .map((e) => PlacePrediction.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorMessage: json['error_message'] as String?,
    );

Map<String, dynamic> _$PlaceAutocompleteResponseToJson(
        PlaceAutocompleteResponse instance) =>
    <String, dynamic>{
      'predictions': instance.predictions,
      'error_message': instance.errorMessage,
    };

PlacePrediction _$PlacePredictionFromJson(Map<String, dynamic> json) =>
    PlacePrediction(
      description: json['description'] as String,
      placeId: json['place_id'] as String,
    );

Map<String, dynamic> _$PlacePredictionToJson(PlacePrediction instance) =>
    <String, dynamic>{
      'description': instance.description,
      'place_id': instance.placeId,
    };
