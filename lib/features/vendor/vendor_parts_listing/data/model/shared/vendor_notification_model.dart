import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_notifications_entity.dart';

class VendorAppNotificationModel extends VendorAppNotificationEntity {
  const VendorAppNotificationModel({
    super.id,
    super.accId,
    super.android,
    super.apns,
    super.body,
    super.createdAt,
    super.data,
    super.notification,
    super.fcmResponse,
    super.messageId,
    super.ok,
    super.projectId,
    super.target,
    super.targetType,
    super.notificationId,
    super.title,
    super.type,
    super.vendId,
  });

  // -------- FROM Firestore --------
  factory VendorAppNotificationModel.fromDoc(
      DocumentSnapshot<Map<String, dynamic>> doc) {
    final m = doc.data() ?? const <String, dynamic>{};

    return VendorAppNotificationModel(
      id: doc.id,
      accId: _asString(m['acc_id']),
      android: _asMap(m['android']),
      apns: _asMap(m['apns']),
      body: _asString(m['body']),
      createdAt: _toDate(m['created_at']),
      data: _dataFromMap(_asMap(m['data'])),
      notification: _notifFromMap(_asMap(m['notification'])),
      fcmResponse: _fcmRespFromMap(_asMap(m['fcm_response'])),
      messageId: _asString(m['message_id']),
      ok: _asBool(m['ok']),
      projectId: _asString(m['project_id']),
      target: _asString(m['target']),
      targetType: _asString(m['target_type']),
      notificationId: _asString(m['notification_id']),
      title: _asString(m['title']),
      type: _asString(m['type']),
      vendId: _asString(m['vend_id']),
    );
  }

  // -------- TO Firestore --------
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      if (accId != null) 'acc_id': accId,
      if (android != null) 'android': android,
      if (apns != null) 'apns': apns,
      if (body != null) 'body': body,
      if (createdAt != null) 'created_at': Timestamp.fromDate(createdAt!),
      if (data != null) 'data': _dataToMap(data!),
      if (notification != null) 'notification': _notifToMap(notification!),
      if (fcmResponse != null) 'fcm_response': _fcmRespToMap(fcmResponse!),
      if (messageId != null) 'message_id': messageId,
      if (ok != null) 'ok': ok,
      if (projectId != null) 'project_id': projectId,
      if (target != null) 'target': target,
      if (targetType != null) 'target_type': targetType,
      if (notificationId != null) 'notification_id': notificationId,
      if (title != null) 'title': title,
      if (type != null) 'type': type,
      if (vendId != null) 'vend_id': vendId,
    };
  }

  // ===== Helpers =====
  static Map<String, dynamic>? _asMap(dynamic v) =>
      (v is Map<String, dynamic>) ? v : null;

  static String? _asString(dynamic v) => v?.toString();

  static bool? _asBool(dynamic v) {
    if (v is bool) return v;
    if (v is num) return v != 0;
    if (v is String) return v.toLowerCase() == 'true';
    return null;
  }

  static int? _asInt(dynamic v) {
    if (v is int) return v;
    if (v is num) return v.toInt();
    return int.tryParse(v?.toString() ?? '');
  }

  static DateTime? _toDate(dynamic v) {
    if (v is Timestamp) return v.toDate();
    if (v is DateTime) return v;
    return null;
  }

  // --- nested: data ---
  static NotificationData? _dataFromMap(Map<String, dynamic>? m) {
    if (m == null) return null;
    return NotificationData(
      accId: _asString(m['acc_id']),
      name: _asString(m['name']),
      notificationId: _asString(m['notification_id']),
      subject: _asString(m['subject']),
      title: _asString(m['title']),
      type: _asString(m['type']),
      vendId: _asString(m['vend_id']),
    );
  }

  static Map<String, dynamic> _dataToMap(NotificationData d) => {
        if (d.accId != null) 'acc_id': d.accId,
        if (d.name != null) 'name': d.name,
        if (d.notificationId != null) 'notification_id': d.notificationId,
        if (d.subject != null) 'subject': d.subject,
        if (d.title != null) 'title': d.title,
        if (d.type != null) 'type': d.type,
        if (d.vendId != null) 'vend_id': d.vendId,
      };

  // --- nested: notification {title, body} ---
  static NotificationContent? _notifFromMap(Map<String, dynamic>? m) {
    if (m == null) return null;
    return NotificationContent(
      title: _asString(m['title']),
      body: _asString(m['body']),
    );
  }

  static Map<String, dynamic> _notifToMap(NotificationContent n) => {
        if (n.title != null) 'title': n.title,
        if (n.body != null) 'body': n.body,
      };

  // --- nested: fcm_response ---
  static FcmResponse? _fcmRespFromMap(Map<String, dynamic>? m) {
    if (m == null) return null;
    return FcmResponse(
      name: _asString(m['name']),
      httpStatus: _asInt(m['http_status']),
      message: _fcmMsgFromMap(_asMap(m['message'])),
    );
  }

  static Map<String, dynamic> _fcmRespToMap(FcmResponse r) => {
        if (r.name != null) 'name': r.name,
        if (r.httpStatus != null) 'http_status': r.httpStatus,
        if (r.message != null) 'message': _fcmMsgToMap(r.message!),
      };

  // --- nested: fcm_response.message ---
  static FcmMessage? _fcmMsgFromMap(Map<String, dynamic>? m) {
    if (m == null) return null;
    return FcmMessage(
      data: _dataFromMap(_asMap(m['data'])),
      notification: _notifFromMap(_asMap(m['notification'])),
      token: _asString(m['token']),
      messageId: _asString(m['message_id']),
    );
  }

  static Map<String, dynamic> _fcmMsgToMap(FcmMessage msg) => {
        if (msg.data != null) 'data': _dataToMap(msg.data!),
        if (msg.notification != null)
          'notification': _notifToMap(msg.notification!),
        if (msg.token != null) 'token': msg.token,
        if (msg.messageId != null) 'message_id': msg.messageId,
      };
}
