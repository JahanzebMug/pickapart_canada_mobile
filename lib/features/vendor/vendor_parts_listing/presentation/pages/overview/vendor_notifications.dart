// vendor_notification.dart
// ignore_for_file: deprecated_member_use

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;

import 'package:picksapart/core/widgets/common/base_layout.dart';
import 'package:picksapart/core/constant/app_images.dart';
import 'package:picksapart/core/constant/app_spacing.dart';
import 'package:picksapart/core/sessions_controllers/vendor_session_controller.dart';
import 'package:picksapart/core/theme/app_text_styles.dart';
import 'package:picksapart/core/theme/colors.dart';

// Entities
import 'package:picksapart/features/vendor/vendor_parts_listing/domain/entities/shared/vendor_all_parts_entity.dart';

class VendorNotification extends StatelessWidget {
  const VendorNotification({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔴 directly access the entity (assuming you stored it globally after API call)
    final VnedorAllPartsEntity? vendorData =
        VendorSessionController().vendorAllvartsEntity;

    // Flatten both notification lists from all parts
    final accountNotis =
        vendorData?.data.expand((p) => p.accountnotifications).toList() ?? [];
    final vendorNotis =
        vendorData?.data.expand((p) => p.notifications).toList() ?? [];

    return BaseLayout(
      topColor: white,
      bottomColor: white,
      child: Padding(
        padding: AppSpacing.paddingH20V20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back row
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
                Text(
                  "Back",
                  style:
                      AppTextStyle.labelSmall.copyWith(color: blackTextColor),
                ),
              ],
            ),
            AppSpacing.height10,
            Center(
              child: Text("Notifications", style: AppTextStyle.titleMedium),
            ),
            AppSpacing.height20,

            _CategoryCard(
              icon: AppImages.accountNotifications,
              title: "Account & Security",
              subtitle: "Password, profile, access & alerts",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => NotificationCategoryPage(
                      title: "Account & Security",
                      category: NotificationCategory.account,
                      vendorId: VendorSessionController().vandorId,
                      accountNotifications: accountNotis,
                    ),
                  ),
                );
              },
            ),
            AppSpacing.height12,
            _CategoryCard(
              icon: AppImages.bussinessNotitfication,
              title: "Business & Promotions",
              subtitle: "Offers, vendor updates & promos",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => NotificationCategoryPage(
                      title: "Business & Promotions",
                      category: NotificationCategory.business,
                      vendorId: VendorSessionController().vandorId,
                      vendorNotifications: vendorNotis,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ======================= CATEGORY CARD =======================

class _CategoryCard extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: appTheme.withOpacity(0.12),
            width: 0.8,
          ),
        ),
        child: Row(
          children: [
            Image.asset(icon, height: 30, width: 30),
            AppSpacing.width16,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: AppTextStyle.bodyLargeBlack500
                          .copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: AppTextStyle.labelSmall.copyWith(
                      color: Colors.black54,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}

// ======================= CATEGORY PAGE =======================

enum NotificationCategory { account, business }

class NotificationCategoryPage extends StatefulWidget {
  final String title;
  final NotificationCategory category;
  final String vendorId;

  final List<AccountNotificationEntity>? accountNotifications;
  final List<NotificationEntity>? vendorNotifications;

  const NotificationCategoryPage({
    super.key,
    required this.title,
    required this.category,
    required this.vendorId,
    this.accountNotifications,
    this.vendorNotifications,
  });

  @override
  State<NotificationCategoryPage> createState() =>
      _NotificationCategoryPageState();
}

class _NotificationCategoryPageState extends State<NotificationCategoryPage> {
  String _extractAndCleanMessage(String? raw) {
    if (raw == null || raw.isEmpty) return '—';

    String text = raw;

    // Try to decode JSON and pull a reasonable field
    try {
      final decoded = json.decode(raw);
      if (decoded is Map<String, dynamic>) {
        if (decoded['message'] != null) {
          text = decoded['message'].toString();
        } else if (decoded['body'] != null) {
          text = decoded['body'].toString();
        } else if (decoded['subject'] != null) {
          text = decoded['subject'].toString();
        }
      }
    } catch (_) {
      // not JSON, keep as-is
    }

    // ✅ Replace "NON" (case-insensitive) with empty string
    text = text.replaceAll(RegExp(r'\bNON\b', caseSensitive: false), '');

    // Cut trailing contact blocks if present
    final lower = text.toLowerCase();
    final phoneIdx = lower.indexOf('phone:');
    final emailIdx = lower.indexOf('email:');
    int cut = -1;
    if (phoneIdx >= 0 && emailIdx >= 0) {
      cut = phoneIdx < emailIdx ? phoneIdx : emailIdx;
    } else if (phoneIdx >= 0) {
      cut = phoneIdx;
    } else if (emailIdx >= 0) {
      cut = emailIdx;
    }
    if (cut >= 0) {
      text = text.substring(0, cut);
    }

    // Normalize whitespace
    text = text.replaceAll(RegExp(r'\s+'), ' ').trim();

    // Ensure nice ending punctuation
    if (text.isNotEmpty &&
        !text.endsWith('.') &&
        !text.endsWith('!') &&
        !text.endsWith('…') &&
        !text.endsWith('؟')) {
      text = text;
    }

    return text;
  }

  // Safer parse for createdAt
  DateTime? _safeParse(String? iso) {
    try {
      if (iso == null) return null;
      return DateTime.tryParse(iso)?.toLocal();
    } catch (_) {
      return null;
    }
  }

  // Sort helpers: newest first by createdAt
  List<AccountNotificationEntity> _sortedAccount(
      List<AccountNotificationEntity> src) {
    final list = List<AccountNotificationEntity>.from(src);
    try {
      list.sort((a, b) {
        final da = _safeParse(a.createdAt);
        final db = _safeParse(b.createdAt);
        if (da == null && db == null) return 0;
        if (da == null) return 1; // nulls last
        if (db == null) return -1;
        return db.compareTo(da); // desc
      });
      return list;
    } catch (_) {
      return list.reversed.toList();
    }
  }

  List<NotificationEntity> _sortedVendor(List<NotificationEntity> src) {
    final list = List<NotificationEntity>.from(src);
    try {
      list.sort((a, b) {
        final da = _safeParse(a.createdAt);
        final db = _safeParse(b.createdAt);
        if (da == null && db == null) return 0;
        if (da == null) return 1;
        if (db == null) return -1;
        return db.compareTo(da);
      });
      return list;
    } catch (_) {
      return list.reversed.toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isAccount = widget.category == NotificationCategory.account;

    // Keep lists strongly typed
    final List<AccountNotificationEntity> accountListRaw =
        widget.accountNotifications ?? const <AccountNotificationEntity>[];
    final List<NotificationEntity> vendorListRaw =
        widget.vendorNotifications ?? const <NotificationEntity>[];

    // Newest first
    final List<AccountNotificationEntity> accountList =
        isAccount ? _sortedAccount(accountListRaw) : const [];
    final List<NotificationEntity> vendorList =
        isAccount ? const [] : _sortedVendor(vendorListRaw);

    final bool isEmpty = isAccount ? accountList.isEmpty : vendorList.isEmpty;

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
            Center(child: Text(widget.title, style: AppTextStyle.titleMedium)),
            AppSpacing.height20,

            if (isEmpty)
              _EmptyNotice(
                icon: isAccount
                    ? Icons.account_circle_outlined
                    : Icons.store_mall_directory_outlined,
                message: isAccount
                    ? "No account notifications found"
                    : "No vendor notifications found",
              )
            else
              Expanded(
                child: isAccount
                    ? ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: accountList.length,
                        itemBuilder: (_, i) {
                          final n = accountList[i]; // AccountNotificationEntity
                          final cleanBody = _extractAndCleanMessage(n.data);
                          final title =
                              (n.type.isNotEmpty) ? n.type : 'Notification';

                          return _NotificationTile(
                            title: title,
                            body: cleanBody,
                            createdAt: n.createdAt,
                          );
                        },
                      )
                    : ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: vendorList.length,
                        itemBuilder: (_, i) {
                          final n = vendorList[i]; // NotificationEntity
                          final cleanBody = _extractAndCleanMessage(n.data);
                          final title =
                              (n.type.isNotEmpty) ? n.type : 'Notification';

                          return _NotificationTile(
                            title: title,
                            body: cleanBody,
                            createdAt: n.createdAt,
                          );
                        },
                      ),
              ),
          ],
        ),
      ),
    );
  }
}

// ======================= EMPTY VIEW =======================

class _EmptyNotice extends StatelessWidget {
  final IconData icon;
  final String message;
  const _EmptyNotice({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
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
