import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'trainer_reservation_response.g.dart';

@JsonSerializable()
class TrainerReservationResponse extends BaseResponse {
  @JsonKey(name: 'total_price')
  final int totalPrice;
  final List<TrainerReservationData> data;

  TrainerReservationResponse({
    required this.totalPrice,
    required this.data,
    required super.status,
    required super.message,
  });

  factory TrainerReservationResponse.fromJson(Map<String, dynamic> json) =>
      _$TrainerReservationResponseFromJson(json);
}

@JsonSerializable()
class TrainerReservationData {
  final int id;
  final String name;
  @JsonKey(name: 'total_price')
  final int totalPrice;

  TrainerReservationData(
    this.totalPrice, {
    required this.id,
    required this.name,
  });

  factory TrainerReservationData.fromJson(Map<String, dynamic> json) =>
      _$TrainerReservationDataFromJson(json);
}
