import 'package:json_annotation/json_annotation.dart';

part 'role_body_request.g.dart';

@JsonSerializable()
class RoleBodyRequest {
  @JsonKey(name: 'role_id')
  final int roleId;
  @JsonKey(name: 'fcm_token')
  final String fcmToken;

  RoleBodyRequest(
      {required this.fcmToken,
      required this.roleId,});

  Map<String, dynamic> toJson() => _$RoleBodyRequestToJson(this);
}
