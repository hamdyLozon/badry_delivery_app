import 'package:freezed_annotation/freezed_annotation.dart';

part 'trainer_finish_reservation_body_request.g.dart';

@JsonSerializable()
class TrainerFinishReservationBodyRequest {
  @JsonKey(name: 'end_price')
  final int endPrice;

  TrainerFinishReservationBodyRequest({
    required this.endPrice,
  });

  Map<String, dynamic> toJson() => _$TrainerFinishReservationBodyRequestToJson(this);
}
