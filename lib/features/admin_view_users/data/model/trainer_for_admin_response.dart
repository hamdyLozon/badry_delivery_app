import 'package:badry_flutter_app/features/auth/data/model/auth_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'trainer_for_admin_response.g.dart';

@JsonSerializable()
class TrainerForAdminResponse {
  final bool ststus;
  final String message;
  final List<UserData> data;

  TrainerForAdminResponse({
    required this.ststus,
    required this.message,
    required this.data,
  });

  factory TrainerForAdminResponse.fromJson(Map<String, dynamic> json) =>
      _$TrainerForAdminResponseFromJson(json);
}