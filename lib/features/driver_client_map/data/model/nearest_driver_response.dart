import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'nearest_driver_response.g.dart';

@JsonSerializable()
class NearestDriverResponse extends BaseResponse{
  @JsonKey(name: 'data')
  final NearestDriveData nearestDriveData;

  NearestDriverResponse({
    required super.status,
    required super.message,
    required this.nearestDriveData,
  });

  factory NearestDriverResponse.fromJson(Map<String, dynamic> json) =>
      _$NearestDriverResponseFromJson(json);
}

@JsonSerializable()
class NearestDriveData{
  final DrivrerClientLocation location;
  final List<DriverData> drivers;

  NearestDriveData({
    required this.location,
    required this.drivers,
  });

  factory NearestDriveData.fromJson(Map<String, dynamic> json) =>
      _$NearestDriveDataFromJson(json);
}

@JsonSerializable()
class DrivrerClientLocation {
  @JsonKey(name: 'user_id_client_driver')
  final int userIdClientDriver;

  @JsonKey(name: 'lat_from')
  final String latFrom;

  @JsonKey(name: 'lon_from')
  final String lonFrom;

  @JsonKey(name: 'lat_to')
  final String latTo;

  @JsonKey(name: 'lon_to')
  final String lonTo;

  @JsonKey(name: 'driver_id')
  final int driverId;

  final int payed;
  final int accepted;

  @JsonKey(name: 'addresstext')
  final String addressText;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  @JsonKey(name: 'created_at')
  final String createdAt;

  final int id;

  DrivrerClientLocation({
    required this.userIdClientDriver,
    required this.latFrom,
    required this.lonFrom,
    required this.latTo,
    required this.lonTo,
    required this.driverId,
    required this.payed,
    required this.accepted,
    required this.addressText,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory DrivrerClientLocation.fromJson(Map<String, dynamic> json) => _$DrivrerClientLocationFromJson(json);
}

@JsonSerializable()
class DriverData {
  final int id;
  final String name;
  final String latitude;
  final String longitude;
  final String image;
  final int evaluation;

  @JsonKey(name: 'no_reservation')
  final String? noReservation;

  @JsonKey(name: 'care_name')
  final String? careName;

  @JsonKey(name: 'price_hour')
  final int priceHour;

  final String? region;
  final int? experience;
  final String? distance;

  @JsonKey(name: 'estimated_time_text')
  final String? estimatedTimeText;

  @JsonKey(name: 'estimated_time_minutes')
  final int? estimatedTimeMinutes;

  @JsonKey(name: 'estimated_price')
  final String? estimatedPrice;

  DriverData({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.image,
    required this.evaluation,
    required this.noReservation,
    required this.careName,
    required this.priceHour,
    required this.region,
    required this.experience,
    required this.distance,
    required this.estimatedTimeText,
    required this.estimatedTimeMinutes,
    required this.estimatedPrice,
  });

  factory DriverData.fromJson(Map<String, dynamic> json) => _$DriverDataFromJson(json);
}