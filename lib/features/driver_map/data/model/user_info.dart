import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_info.g.dart';

// Using a generic UserInfo for both Client and Driver as structure is identical
@JsonSerializable()
class UserInfo {
  final dynamic id; // Can be int or string
  final String name;
  final double lat;
  final double lng;

  UserInfo({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) =>
      _$UserInfoFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoToJson(this);
}

