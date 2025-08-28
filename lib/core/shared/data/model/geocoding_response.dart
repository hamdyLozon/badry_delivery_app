import 'package:freezed_annotation/freezed_annotation.dart';

part 'geocoding_response.g.dart';

@JsonSerializable()
class GeocodingResponse {
  final List<GeocodingResult> results;
  final String status;

  GeocodingResponse({required this.results, required this.status});

  factory GeocodingResponse.fromJson(Map<String, dynamic> json) =>
      _$GeocodingResponseFromJson(json);
  Map<String, dynamic> toJson() => _$GeocodingResponseToJson(this);

  /// 🔍 دالة لإرجاع عنوان بشري مفهوم مثل شارع أو حي أو مدينة
  String getReadableComponents() {
    final preferredTypes = {
      'street_address',
      'route',
      'sublocality',
      'neighborhood',
      'locality',
      'administrative_area_level_1',
      'administrative_area_level_2',
      'premise',
      'point_of_interest',
    };

    final Set<String> components = {};

    for (final result in results) {
      for (final component in result.addressComponents) {
        if (component.types.any((type) => preferredTypes.contains(type))) {
          components.add(component.longName);
        }
      }
    }

    return components.toList().join(', ');
  }
}

@JsonSerializable()
class GeocodingResult {
  @JsonKey(name: 'formatted_address')
  final String formattedAddress;

  @JsonKey(name: 'address_components')
  final List<AddressComponent> addressComponents;

  GeocodingResult(
      {required this.formattedAddress, required this.addressComponents});

  factory GeocodingResult.fromJson(Map<String, dynamic> json) =>
      _$GeocodingResultFromJson(json);
  Map<String, dynamic> toJson() => _$GeocodingResultToJson(this);
}

@JsonSerializable()
class AddressComponent {
  @JsonKey(name: 'long_name')
  final String longName;

  @JsonKey(name: 'short_name')
  final String shortName;

  final List<String> types;

  AddressComponent({
    required this.longName,
    required this.shortName,
    required this.types,
  });

  factory AddressComponent.fromJson(Map<String, dynamic> json) =>
      _$AddressComponentFromJson(json);
  Map<String, dynamic> toJson() => _$AddressComponentToJson(this);
}
