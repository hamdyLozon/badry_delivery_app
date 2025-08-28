// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RatingResponse _$RatingResponseFromJson(Map<String, dynamic> json) =>
    RatingResponse(
      status: json['status'] as bool,
      message: json['message'] as String,
      data: (json['response'] as List<dynamic>)
          .map((e) => Rating.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RatingResponseToJson(RatingResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'response': instance.data,
    };

Rating _$RatingFromJson(Map<String, dynamic> json) => Rating(
      id: (json['id'] as num).toInt(),
      bookingId: (json['booking_id'] as num?)?.toInt(),
      trainerId: (json['trainer_id'] as num?)?.toInt(),
      clientId: (json['client_id'] as num?)?.toInt(),
      starsNo: (json['stars_no'] as num?)?.toInt(),
      note: json['note'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      client: json['client'] == null
          ? null
          : UserData.fromJson(json['client'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RatingToJson(Rating instance) => <String, dynamic>{
      'id': instance.id,
      'booking_id': instance.bookingId,
      'trainer_id': instance.trainerId,
      'client_id': instance.clientId,
      'stars_no': instance.starsNo,
      'note': instance.note,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'client': instance.client,
    };
