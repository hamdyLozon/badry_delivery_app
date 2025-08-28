import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rating_response.g.dart';

@JsonSerializable()
class RatingResponse {
  final bool status;
  final String message;
  @JsonKey(name: 'response')
  final List<Rating> data;

  RatingResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory RatingResponse.fromJson(Map<String, dynamic> json) =>
      _$RatingResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RatingResponseToJson(this);
}

@JsonSerializable()
class Rating {
  final int id;
  @JsonKey(name: 'booking_id')
  final int? bookingId;
  @JsonKey(name: 'trainer_id')
  final int? trainerId;
  @JsonKey(name: 'client_id')
  final int? clientId;
  @JsonKey(name: 'stars_no')
  final int? starsNo;
  final String? note;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final UserData? client;

  Rating({
    required this.id,
    required this.bookingId,
    required this.trainerId,
    required this.clientId,
    required this.starsNo,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.client,
  });

  factory Rating.fromJson(Map<String, dynamic> json) => _$RatingFromJson(json);

  Map<String, dynamic> toJson() => _$RatingToJson(this);
}
