// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nearest_driver_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NearestDriverResponse _$NearestDriverResponseFromJson(
        Map<String, dynamic> json) =>
    NearestDriverResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      nearestDriveData:
          NearestDriveData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NearestDriverResponseToJson(
        NearestDriverResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.nearestDriveData,
    };

NearestDriveData _$NearestDriveDataFromJson(Map<String, dynamic> json) =>
    NearestDriveData(
      location: DrivrerClientLocation.fromJson(
          json['location'] as Map<String, dynamic>),
      drivers: (json['drivers'] as List<dynamic>)
          .map((e) => DriverData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NearestDriveDataToJson(NearestDriveData instance) =>
    <String, dynamic>{
      'location': instance.location,
      'drivers': instance.drivers,
    };

DrivrerClientLocation _$DrivrerClientLocationFromJson(
        Map<String, dynamic> json) =>
    DrivrerClientLocation(
      userIdClientDriver: (json['user_id_client_driver'] as num).toInt(),
      latFrom: json['lat_from'] as String,
      lonFrom: json['lon_from'] as String,
      latTo: json['lat_to'] as String,
      lonTo: json['lon_to'] as String,
      driverId: (json['driver_id'] as num).toInt(),
      payed: (json['payed'] as num).toInt(),
      accepted: (json['accepted'] as num).toInt(),
      addressText: json['addresstext'] as String,
      updatedAt: json['updated_at'] as String,
      createdAt: json['created_at'] as String,
      id: (json['id'] as num).toInt(),
    );

Map<String, dynamic> _$DrivrerClientLocationToJson(
        DrivrerClientLocation instance) =>
    <String, dynamic>{
      'user_id_client_driver': instance.userIdClientDriver,
      'lat_from': instance.latFrom,
      'lon_from': instance.lonFrom,
      'lat_to': instance.latTo,
      'lon_to': instance.lonTo,
      'driver_id': instance.driverId,
      'payed': instance.payed,
      'accepted': instance.accepted,
      'addresstext': instance.addressText,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'id': instance.id,
    };

DriverData _$DriverDataFromJson(Map<String, dynamic> json) => DriverData(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      latitude: json['latitude'] as String,
      longitude: json['longitude'] as String,
      image: json['image'] as String,
      evaluation: (json['evaluation'] as num).toInt(),
      noReservation: json['no_reservation'] as String?,
      careName: json['care_name'] as String?,
      priceHour: (json['price_hour'] as num).toInt(),
      region: json['region'] as String?,
      experience: (json['experience'] as num?)?.toInt(),
      distance: json['distance'] as String?,
      estimatedTimeText: json['estimated_time_text'] as String?,
      estimatedTimeMinutes: (json['estimated_time_minutes'] as num?)?.toInt(),
      estimatedPrice: json['estimated_price'] as String?,
    );

Map<String, dynamic> _$DriverDataToJson(DriverData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'image': instance.image,
      'evaluation': instance.evaluation,
      'no_reservation': instance.noReservation,
      'care_name': instance.careName,
      'price_hour': instance.priceHour,
      'region': instance.region,
      'experience': instance.experience,
      'distance': instance.distance,
      'estimated_time_text': instance.estimatedTimeText,
      'estimated_time_minutes': instance.estimatedTimeMinutes,
      'estimated_price': instance.estimatedPrice,
    };
