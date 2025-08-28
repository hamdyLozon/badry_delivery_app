// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationsResponse _$NotificationsResponseFromJson(
        Map<String, dynamic> json) =>
    NotificationsResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : NotificationData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotificationsResponseToJson(
        NotificationsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

NotificationData _$NotificationDataFromJson(Map<String, dynamic> json) =>
    NotificationData(
      notifications: (json['notifications'] as List<dynamic>?)
          ?.map((e) => NotificationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NotificationDataToJson(NotificationData instance) =>
    <String, dynamic>{
      'notifications': instance.notifications,
    };

NotificationItem _$NotificationItemFromJson(Map<String, dynamic> json) =>
    NotificationItem(
      id: json['id'] as String?,
      type: json['type'] as String?,
      notifiableType: json['notifiable_type'] as String?,
      notifiableId: (json['notifiable_id'] as num?)?.toInt(),
      data: NotificationMessageData.fromJson(
          json['data'] as Map<String, dynamic>),
      readAt: json['read_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$NotificationItemToJson(NotificationItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'notifiable_type': instance.notifiableType,
      'notifiable_id': instance.notifiableId,
      'data': instance.data,
      'read_at': instance.readAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

NotificationMessageData _$NotificationMessageDataFromJson(
        Map<String, dynamic> json) =>
    NotificationMessageData(
      json['day_name'] as String?,
      json['time'] as String?,
      (json['user_id'] as num?)?.toInt(),
      (json['accepted'] as num?)?.toInt(),
      title: json['title'] as String?,
      body: json['body'] as String?,
      bookingId: (json['booking_id'] as num?)?.toInt(),
      clientName: json['client_name'] as String?,
    );

Map<String, dynamic> _$NotificationMessageDataToJson(
        NotificationMessageData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'body': instance.body,
      'booking_id': instance.bookingId,
      'client_name': instance.clientName,
      'day_name': instance.dayName,
      'time': instance.time,
      'user_id': instance.userId,
      'accepted': instance.accepted,
    };
