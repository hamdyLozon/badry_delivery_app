import 'package:json_annotation/json_annotation.dart';

part 'verification_code_body_request.g.dart';

@JsonSerializable()
class VerificationCodeBodyRequest {
  final int code;

  VerificationCodeBodyRequest(
      {required this.code,});

  Map<String, dynamic> toJson() => _$VerificationCodeBodyRequestToJson(this);
}
