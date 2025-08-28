import 'package:json_annotation/json_annotation.dart';

part 'sign_in_body_request.g.dart';

@JsonSerializable()
class SignInBodyRequest {
  @JsonKey(name: 'no_mobile')
  final String mobileNumber;
  @JsonKey(name: 'fcm_token')
  final String fcmToken;

  SignInBodyRequest(
      {required this.mobileNumber,required this.fcmToken,});

  Map<String, dynamic> toJson() => _$SignInBodyRequestToJson(this);
}
