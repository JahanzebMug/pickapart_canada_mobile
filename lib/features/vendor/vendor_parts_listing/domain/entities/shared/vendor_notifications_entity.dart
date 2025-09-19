// lib/features/notifications/domain/entities/app_notification_entity.dart
import 'package:equatable/equatable.dart';

class VendorAppNotificationEntity extends Equatable {
  /// Firestore doc id
  final String? id;

  // ===== Top-level fields (as per sample) =====
  final String? accId; // acc_id (top-level)
  final Map<String, dynamic>? android;
  final Map<String, dynamic>? apns;

  final String? body;
  final DateTime? createdAt;

  final NotificationData? data;
  final NotificationContent? notification;

  final FcmResponse? fcmResponse;

  final String? messageId;
  final bool? ok;
  final String? projectId;
  final String? target;
  final String? targetType;

  final String? notificationId;
  final String? title;
  final String? type;
  final String? vendId;

  const VendorAppNotificationEntity({
    this.id,
    this.accId,
    this.android,
    this.apns,
    this.body,
    this.createdAt,
    this.data,
    this.notification,
    this.fcmResponse,
    this.messageId,
    this.ok,
    this.projectId,
    this.target,
    this.targetType,
    this.notificationId,
    this.title,
    this.type,
    this.vendId,
  });

  @override
  List<Object?> get props => [
        id,
        accId,
        android,
        apns,
        body,
        createdAt,
        data,
        notification,
        fcmResponse,
        messageId,
        ok,
        projectId,
        target,
        targetType,
        notificationId,
        title,
        type,
        vendId,
      ];
}

// ===== Nested: data =====
class NotificationData extends Equatable {
  final String? accId;
  final String? name;
  final String? notificationId;
  final String? subject;
  final String? title;
  final String? type;
  final String? vendId;

  const NotificationData({
    this.accId,
    this.name,
    this.notificationId,
    this.subject,
    this.title,
    this.type,
    this.vendId,
  });

  @override
  List<Object?> get props =>
      [accId, name, notificationId, subject, title, type, vendId];
}

// ===== Nested: notification {title, body} =====
class NotificationContent extends Equatable {
  final String? title;
  final String? body;

  const NotificationContent({this.title, this.body});

  @override
  List<Object?> get props => [title, body];
}

// ===== Nested: fcm_response =====
class FcmResponse extends Equatable {
  final String? name; // e.g., "projects/.../messages/..."
  final int? httpStatus; // 200
  final FcmMessage? message;

  const FcmResponse({this.name, this.httpStatus, this.message});

  @override
  List<Object?> get props => [name, httpStatus, message];
}

// ===== Nested: fcm_response.message =====
class FcmMessage extends Equatable {
  final NotificationData? data; // same keys as top-level data
  final NotificationContent? notification; // title/body inside message
  final String? token; // target token
  final String? messageId; // message_id inside message

  const FcmMessage({
    this.data,
    this.notification,
    this.token,
    this.messageId,
  });

  @override
  List<Object?> get props => [data, notification, token, messageId];
}
