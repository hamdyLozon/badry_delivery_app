import 'package:json_annotation/json_annotation.dart';

part 'notifications_response.g.dart';

@JsonSerializable()
class NotificationsResponse {
  final bool? status;
  final String? message;
  final NotificationData? data;

  NotificationsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsResponseToJson(this);
}

@JsonSerializable()
class NotificationData {
  final List<NotificationItem>? notifications;

  NotificationData({required this.notifications});

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDataToJson(this);
}

@JsonSerializable()
class NotificationItem {
  final String? id;
  final String? type;
  @JsonKey(name: 'notifiable_type')
  final String? notifiableType;
  @JsonKey(name: 'notifiable_id')
  final int? notifiableId;
  final NotificationMessageData data;
  @JsonKey(name: 'read_at')
  final String? readAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  NotificationItem({
    required this.id,
    required this.type,
    required this.notifiableType,
    required this.notifiableId,
    required this.data,
    this.readAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationItemToJson(this);
}

@JsonSerializable()
class NotificationMessageData {
  final String? title;
  final String? body;
  @JsonKey(name: 'booking_id')
  final int? bookingId;
  @JsonKey(name: 'client_name')
  final String? clientName;
  @JsonKey(name: 'day_name')
  final String? dayName;
  @JsonKey(name: 'time')
  final String? time;
  @JsonKey(name: 'user_id')
  final int? userId;
  final int? accepted;

  NotificationMessageData(
    this.dayName,
    this.time,
    this.userId, this.accepted, {
    required this.title,
    required this.body,
    required this.bookingId,
    required this.clientName,
  });

  factory NotificationMessageData.fromJson(Map<String, dynamic> json) =>
      _$NotificationMessageDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationMessageDataToJson(this);
}
