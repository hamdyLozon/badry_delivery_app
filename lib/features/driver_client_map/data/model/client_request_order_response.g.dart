// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_request_order_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClientRequestOrderResponse _$ClientRequestOrderResponseFromJson(
        Map<String, dynamic> json) =>
    ClientRequestOrderResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ClientRequestOrderData.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ClientRequestOrderResponseToJson(
        ClientRequestOrderResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

ClientRequestOrderData _$ClientRequestOrderDataFromJson(
        Map<String, dynamic> json) =>
    ClientRequestOrderData(
      clientRequestOrderInfo: ClientRequestOrderInfo.fromJson(
          json['request '] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ClientRequestOrderDataToJson(
        ClientRequestOrderData instance) =>
    <String, dynamic>{
      'request ': instance.clientRequestOrderInfo,
    };

ClientRequestOrderInfo _$ClientRequestOrderInfoFromJson(
        Map<String, dynamic> json) =>
    ClientRequestOrderInfo(
      id: (json['id'] as num).toInt(),
      userIdClientDriver: (json['user_id_client_driver'] as num?)?.toInt(),
      latFrom: json['lat_from'] as String?,
      lonFrom: json['lon_from'] as String?,
      latTo: json['lat_to'] as String?,
      lonTo: json['lon_to'] as String?,
      addresstext: json['addresstext'] as String?,
      driverId: (json['driver_id'] as num?)?.toInt(),
      accepted: (json['accepted'] as num?)?.toInt(),
      payed: (json['payed'] as num?)?.toInt(),
      client: json['client'] == null
          ? null
          : UserData.fromJson(json['client'] as Map<String, dynamic>),
      driver: json['driver'] == null
          ? null
          : UserData.fromJson(json['driver'] as Map<String, dynamic>),
      endPrice: (json['end_price'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$ClientRequestOrderInfoToJson(
        ClientRequestOrderInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id_client_driver': instance.userIdClientDriver,
      'lat_from': instance.latFrom,
      'lon_from': instance.lonFrom,
      'lat_to': instance.latTo,
      'lon_to': instance.lonTo,
      'addresstext': instance.addresstext,
      'driver_id': instance.driverId,
      'accepted': instance.accepted,
      'payed': instance.payed,
      'end_price': instance.endPrice,
      'client': instance.client,
      'driver': instance.driver,
    };
