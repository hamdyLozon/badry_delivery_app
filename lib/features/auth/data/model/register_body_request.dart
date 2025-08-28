import 'package:json_annotation/json_annotation.dart';

part 'register_body_request.g.dart';

@JsonSerializable()
class RegisterBodyRequest {
  @JsonKey(name: 'role_id')
  final int roleId;
  final String gender;
  final String name;
  @JsonKey(name: 'no_mobile')
  final String noMobile;
  final String email;
  final String city;
  final String region;
  @JsonKey(name: 'fcm_token')
  final String fcmToken;

  RegisterBodyRequest(
      {required this.fcmToken,
      required this.roleId,
      required this.gender,
      required this.name,
      required this.noMobile,
      required this.email,
      required this.city,
      required this.region});

  Map<String, dynamic> toJson() => _$RegisterBodyRequestToJson(this);
}
