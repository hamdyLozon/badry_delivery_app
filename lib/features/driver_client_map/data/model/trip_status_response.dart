import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_status_response.g.dart';

@JsonSerializable()
class TripStatusResponse {
  final bool? status;

  final TripData? data;

  TripStatusResponse({
    required this.status,
    this.data,
  });

  factory TripStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$TripStatusResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TripStatusResponseToJson(this);
}

@JsonSerializable()
class TripData {
  final int? id;

  @JsonKey(name: 'user_id_client_driver')
  final int? userIdClientDriver;

  @JsonKey(name: 'lat_from')
  final String? latFrom;

  @JsonKey(name: 'lon_from')
  final String? lonFrom;

  @JsonKey(name: 'lat_to')
  final String ?latTo;

  @JsonKey(name: 'lon_to')
  final String? lonTo;

  @JsonKey(name: 'end_price')
  final int? endPrice;

  final String? addresstext;

  @JsonKey(name: 'driver_id')
  final int? driverId;
  final int? tripRate;

  final int? accepted;
  final int? payed;

  final UserData? client;
  final UserData? driver;

  TripData({
    required this.id,
    required this.userIdClientDriver,
    required this.latFrom,
    required this.lonFrom,
    required this.latTo,
    required this.lonTo,
    this.endPrice,
    this.tripRate,
    required this.addresstext,
    required this.driverId,
    required this.accepted,
    required this.payed,
    this.client,
    this.driver,
  });

  factory TripData.fromJson(Map<String, dynamic> json) =>
      _$TripDataFromJson(json);

  Map<String, dynamic> toJson() => _$TripDataToJson(this);
}

