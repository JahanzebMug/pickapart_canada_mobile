// garage_notifications.dart
// ignore_for_file: deprecated_member_use

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;

import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/sessions_controllers/session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';

class GarageNotifications extends StatelessWidget {
  const GarageNotifications({super.key});

  @override
  Widget build(BuildContext context) {
    final raw = SessionController()
        .notifications; // List<NotificationModel> or List<Map>
    final items = _parseAndSort(raw);

    return BaseLayout(
      topColor: white,
      bottomColor: white,
      child: Padding(
        padding: AppSpacing.paddingH10V20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Image.asset(
                    AppImages.singleBackBtn,
                    height: 20,
                    width: 20,
                    color: blackTextColor,
                  ),
                ),
                AppSpacing.width20,
                Text("Back",
                    style: AppTextStyle.labelSmall
                        .copyWith(color: blackTextColor)),
              ],
            ),
            AppSpacing.height10,
            Center(
                child: Text("Notifications", style: AppTextStyle.titleMedium)),
            AppSpacing.height20,

            if (items.isEmpty)
              const _EmptyNotice(
                icon: Icons.notifications_none_rounded,
                message: "No notifications found",
              )
            else
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: items.length,
                  itemBuilder: (_, i) {
                    final n = items[i];
                    return _NotificationTile(
                      title:
                          n.type?.isNotEmpty == true ? n.type : 'Notification',
                      body: n.message?.isNotEmpty == true ? n.message : '—',
                      createdAt: n.createdAtIso ?? '',
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ------- helpers -------

  List<_GarageNotiItem> _parseAndSort(dynamic rawList) {
    final parsed = <_GarageNotiItem>[];

    if (rawList is List) {
      for (final n in rawList) {
        final item = _GarageNotiItem.tryParse(n);
        if (item != null) parsed.add(item);
      }
    }

    // newest first
    parsed.sort((a, b) {
      final da = _GarageNotiItem.safeParse(a.createdAtIso);
      final db = _GarageNotiItem.safeParse(b.createdAtIso);
      if (da == null && db == null) return 0;
      if (da == null) return 1;
      if (db == null) return -1;
      return db.compareTo(da);
    });

    return parsed;
  }
}

// ======================= EMPTY VIEW =======================

class _EmptyNotice extends StatelessWidget {
  final IconData icon;
  final String message;
  const _EmptyNotice({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: Colors.black26),
            const SizedBox(height: 12),
            Text(
              message,
              style: const TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================= LIST ITEM =======================

class _NotificationTile extends StatelessWidget {
  final String? title;
  final String? body;
  final String createdAt;

  const _NotificationTile({
    this.title,
    this.body,
    required this.createdAt,
  });

  @override
  Widget build(BuildContext context) {
    final when = _formatWhen(createdAt);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Card(
        elevation: 0.5,
        color: white,
        surfaceTintColor: white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: BorderSide(
            color: appTheme.withOpacity(0.2),
            width: 0.5,
          ),
        ),
        child: Padding(
          padding: AppSpacing.paddingH10V10,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(AppImages.notif, height: 30, width: 30),
              AppSpacing.width20,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title ?? 'Notification',
                      style: const TextStyle(
                        color: blackTextColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        height: 1,
                      ),
                    ),
                    AppSpacing.height10,
                    Text(
                      body ?? '—',
                      style: const TextStyle(
                        color: blackTextColor,
                        fontWeight: FontWeight.normal,
                        fontSize: 12,
                        height: 1.2,
                      ),
                    ),
                    AppSpacing.height10,
                    Row(
                      children: [
                        const Icon(Icons.access_time,
                            size: 12, color: Colors.black),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            when,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 11,
                              height: 1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // today -> exact time; else 1 day ago / X days / X weeks / timeago
  String _formatWhen(String createdAt) {
    try {
      final dt = DateTime.tryParse(createdAt)?.toLocal();
      if (dt == null) return '';
      final now = DateTime.now();
      final diff = now.difference(dt);

      if (diff.inDays == 0 && now.day == dt.day) {
        return DateFormat('MMM dd, yyyy – hh:mm a').format(dt);
      } else if (diff.inDays == 1 || (diff.inDays == 0 && now.day != dt.day)) {
        return '1 day ago';
      } else if (diff.inDays < 7) {
        return '${diff.inDays} days ago';
      } else if (diff.inDays < 30) {
        final weeks = (diff.inDays / 7).floor();
        return '$weeks week${weeks > 1 ? 's' : ''} ago';
      } else {
        return timeago.format(dt);
      }
    } catch (_) {
      return '';
    }
  }
}

// ======================= MODEL PARSE (supports models & maps) =======================

class _GarageNotiItem {
  final String? type;
  final String? message;
  final String? createdAtIso;

  _GarageNotiItem({
    required this.type,
    required this.message,
    required this.createdAtIso,
  });

  static _GarageNotiItem? tryParse(dynamic n) {
    try {
      // ---- TYPE ----
      String? type;
      if (n is Map) {
        type = _stringOrNull(n['type']);
      } else {
        try {
          type = _stringOrNull((n as dynamic).type);
        } catch (_) {}
      }
      type ??= 'Notification';

      // ---- DATA / MESSAGE ----
      String? message;

      dynamic dataRaw;
      if (n is Map) {
        dataRaw = n['data'];
      } else {
        try {
          dataRaw = (n as dynamic).data;
        } catch (_) {}
      }

      if (dataRaw is String) {
        final trimmed = dataRaw.trim();
        if (trimmed.isNotEmpty) {
          // try decode JSON then pick message/body/subject
          try {
            final decoded = json.decode(trimmed);
            if (decoded is Map<String, dynamic>) {
              message = _stringOrNull(decoded['message']) ??
                  _stringOrNull(decoded['body']) ??
                  _stringOrNull(decoded['subject']) ??
                  trimmed;
            } else {
              message = trimmed;
            }
          } catch (_) {
            message = trimmed;
          }
        }
      } else if (dataRaw is Map) {
        message = _stringOrNull(dataRaw['message']) ??
            _stringOrNull(dataRaw['body']) ??
            _stringOrNull(dataRaw['subject']);
      }

      // fallback to root "message" if exists
      if ((message == null || message.isEmpty)) {
        if (n is Map) {
          message = _stringOrNull(n['message']);
        } else {
          try {
            message = _stringOrNull((n as dynamic).message);
          } catch (_) {}
        }
      }

      // Clean + normalize message
      message = (message ?? '')
          .replaceAll(RegExp(r'\bNON\b', caseSensitive: false), '')
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim();
      if (message.isEmpty) message = '—';

      // ---- CREATED AT ----
      dynamic createdRaw;
      if (n is Map) {
        createdRaw = n['createdAt'] ??
            n['created_at'] ??
            n['created'] ??
            n['readAt'] ??
            n['updatedAt'];
      } else {
        try {
          createdRaw = (n as dynamic).createdAt;
        } catch (_) {}
        createdRaw ??= _tryDyn(n, 'created_at');
        createdRaw ??= _tryDyn(n, 'created');
        createdRaw ??= _tryDyn(n, 'readAt');
        createdRaw ??= _tryDyn(n, 'updatedAt');
      }
      final createdIso = _normalizeToIso(createdRaw);

      return _GarageNotiItem(
        type: type,
        message: message,
        createdAtIso: createdIso,
      );
    } catch (_) {
      return null;
    }
  }

  static DateTime? safeParse(String? iso) {
    try {
      if (iso == null) return null;
      return DateTime.tryParse(iso)?.toLocal();
    } catch (_) {
      return null;
    }
  }

  static String? _normalizeToIso(dynamic raw) {
    try {
      if (raw == null) return null;

      if (raw is String) {
        // numeric string?
        final asInt = int.tryParse(raw);
        if (asInt != null) return _normalizeToIso(asInt);
        final dt = DateTime.tryParse(raw);
        return dt?.toLocal().toIso8601String();
      }

      if (raw is int) {
        // seconds vs ms
        final millis = raw > 1000000000000 ? raw : raw * 1000;
        return DateTime.fromMillisecondsSinceEpoch(millis)
            .toLocal()
            .toIso8601String();
      }
    } catch (_) {}
    return null;
  }

  // Try getting a dynamic property by name (limited, no mirrors).
  static dynamic _tryDyn(dynamic n, String prop) {
    try {
      switch (prop) {
        case 'created_at':
          return (n as dynamic).created_at;
        case 'createdAt':
          return (n as dynamic).createdAt;
        case 'created':
          return (n as dynamic).created;
        case 'readAt':
          return (n as dynamic).readAt;
        case 'updatedAt':
          return (n as dynamic).updatedAt;
        case 'data':
          return (n as dynamic).data;
        case 'type':
          return (n as dynamic).type;
        case 'message':
          return (n as dynamic).message;
      }
    } catch (_) {}
    return null;
  }

  static String? _stringOrNull(dynamic v) => v?.toString();
}
