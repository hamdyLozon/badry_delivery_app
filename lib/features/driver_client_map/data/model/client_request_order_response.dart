import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'client_request_order_response.g.dart';

@JsonSerializable()
class ClientRequestOrderResponse {
  final bool? status;
  final String? message;
  final ClientRequestOrderData? data;

  ClientRequestOrderResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ClientRequestOrderResponse.fromJson(Map<String, dynamic> json) =>
      _$ClientRequestOrderResponseFromJson(json);

}

@JsonSerializable()
class ClientRequestOrderData {
  @JsonKey(name: 'request ')
  final ClientRequestOrderInfo clientRequestOrderInfo;

  ClientRequestOrderData({required this.clientRequestOrderInfo});

  factory ClientRequestOrderData.fromJson(Map<String, dynamic> json) =>
      _$ClientRequestOrderDataFromJson(json);

}

@JsonSerializable()
class ClientRequestOrderInfo {
  final int id;
  @JsonKey(name: 'user_id_client_driver')
  final int? userIdClientDriver;
  @JsonKey(name: 'lat_from')
  final String? latFrom;
  @JsonKey(name: 'lon_from')
  final String? lonFrom;
  @JsonKey(name: 'lat_to')
  final String? latTo;
  @JsonKey(name: 'lon_to')
  final String? lonTo;
  final String? addresstext;
  @JsonKey(name: 'driver_id')
  final int? driverId;
  final int? accepted;
  final int? payed;
  @JsonKey(name: 'end_price')
  final double? endPrice;
  final UserData? client;
  final UserData? driver;

  ClientRequestOrderInfo({
    required this.id,
    required this.userIdClientDriver,
    required this.latFrom,
    required this.lonFrom,
    required this.latTo,
    required this.lonTo,
    required this.addresstext,
    required this.driverId,
    required this.accepted,
    required this.payed,
    required this.client,
    this.driver,
    this.endPrice,
  });

  factory ClientRequestOrderInfo.fromJson(Map<String, dynamic> json) =>
      _$ClientRequestOrderInfoFromJson(json);

}

