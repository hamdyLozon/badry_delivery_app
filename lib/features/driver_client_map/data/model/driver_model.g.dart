// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'driver_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DriverModelImpl _$$DriverModelImplFromJson(Map<String, dynamic> json) =>
    _$DriverModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      carModel: json['carModel'] as String,
      licensePlate: json['licensePlate'] as String,
      rating: (json['rating'] as num).toDouble(),
      eta: json['eta'] as String,
      profileImageUrl: json['profileImageUrl'] as String?,
    );

Map<String, dynamic> _$$DriverModelImplToJson(_$DriverModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'carModel': instance.carModel,
      'licensePlate': instance.licensePlate,
      'rating': instance.rating,
      'eta': instance.eta,
      'profileImageUrl': instance.profileImageUrl,
    };
