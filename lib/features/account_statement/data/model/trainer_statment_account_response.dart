import 'package:badry_flutter_app/core/helper/base_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trainer_statment_account_response.g.dart';

@JsonSerializable()
class TrainerStatmentAccountResponse extends BaseResponse {
  @JsonKey(name: 'total_price')
  final int totalPrice;

  @JsonKey(name: 'commission_percentage')
  final int? commissionPercentage;

  @JsonKey(name: 'trainer_balance')
  final int? trainerBalance;

  final List<TrainerStatmentAccountData> data;

  TrainerStatmentAccountResponse({
    required super.status,
    required super.message,
    required this.totalPrice,
    required this.commissionPercentage,
    required this.trainerBalance,
    required this.data,
  });

  factory TrainerStatmentAccountResponse.fromJson(Map<String, dynamic> json) =>
      _$TrainerStatmentAccountResponseFromJson(json);
}

@JsonSerializable()
class TrainerStatmentAccountData {
  @JsonKey(name: 'client_name')
  final String? clientName;

  final String? date;
  final String? time;

  @JsonKey(name: 'price_hour')
  final int? priceHour;

  @JsonKey(name: 'pickup_time')
  final String? pickupTime;

  @JsonKey(name: 'end_price')
  final int? endPrice;

  TrainerStatmentAccountData({
    required this.clientName,
    required this.date,
    required this.time,
    required this.priceHour,
    required this.pickupTime,
    required this.endPrice,
  });

  factory TrainerStatmentAccountData.fromJson(Map<String, dynamic> json) =>
      _$TrainerStatmentAccountDataFromJson(json);
}
