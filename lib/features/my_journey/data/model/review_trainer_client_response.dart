import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'review_trainer_client_response.g.dart';

@JsonSerializable()
class ReviewTrainerClientResponse extends BaseResponse {
  final ReviewData data;

  ReviewTrainerClientResponse({
    required this.data,
    required super.status,
    required super.message,
  });

  factory ReviewTrainerClientResponse.fromJson(Map<String, dynamic> json) =>
      _$ReviewTrainerClientResponseFromJson(json);
}


@JsonSerializable()
class ReviewData {
  @JsonKey(name: 'totalReviews')
  final int totalReviews;

  ReviewData({required this.totalReviews});

  factory ReviewData.fromJson(Map<String, dynamic> json) =>
      _$ReviewDataFromJson(json);
}
