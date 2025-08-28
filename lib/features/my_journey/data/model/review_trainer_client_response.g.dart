// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_trainer_client_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewTrainerClientResponse _$ReviewTrainerClientResponseFromJson(
        Map<String, dynamic> json) =>
    ReviewTrainerClientResponse(
      data: ReviewData.fromJson(json['data'] as Map<String, dynamic>),
      status: json['status'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ReviewTrainerClientResponseToJson(
        ReviewTrainerClientResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

ReviewData _$ReviewDataFromJson(Map<String, dynamic> json) => ReviewData(
      totalReviews: (json['totalReviews'] as num).toInt(),
    );

Map<String, dynamic> _$ReviewDataToJson(ReviewData instance) =>
    <String, dynamic>{
      'totalReviews': instance.totalReviews,
    };
