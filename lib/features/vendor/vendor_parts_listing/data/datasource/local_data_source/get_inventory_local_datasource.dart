// vendor_inventory_category_local_ds.dart
// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/part_listing/inventry_category_model.dart';

abstract interface class VendorInventoryCategoryLocalDataSource {
  InventoryCategoryModel? getCached(String vendorId);
  Future<void> cacheRaw(String vendorId, Map<String, dynamic> rawJson);
  Future<void> clear({String? vendorId});
  DateTime? lastUpdatedAt(String vendorId);
  bool isFresh(String vendorId, {Duration ttl});
}

enum _InvBoxKeys {
  // We will build keys like:
  // "dataJson:<vendorId>" and "updatedAtMillis:<vendorId>"
  dataJsonPrefix,
  updatedAtMillisPrefix,
}

class VendorInventoryCategoryLocalDataSourceImpl
    implements VendorInventoryCategoryLocalDataSource {
  static const String _boxName = 'vendor_inventory_category_box';
  late final Box _box;

  VendorInventoryCategoryLocalDataSourceImpl._(this._box);

  static Future<VendorInventoryCategoryLocalDataSourceImpl> create() async {
    await Hive.initFlutter();
    final box = await Hive.openBox(_boxName);
    return VendorInventoryCategoryLocalDataSourceImpl._(box);
  }

  String _dataKey(String vendorId) =>
      '${_InvBoxKeys.dataJsonPrefix.name}:$vendorId';
  String _tsKey(String vendorId) =>
      '${_InvBoxKeys.updatedAtMillisPrefix.name}:$vendorId';

  @override
  InventoryCategoryModel? getCached(String vendorId) {
    final jsonString = _box.get(_dataKey(vendorId)) as String?;
    if (jsonString == null) return null;
    try {
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      return InventoryCategoryModel.fromJson(map);
    } catch (_) {
      // If corrupted, clear only this vendor’s cache
      clear(vendorId: vendorId);
      return null;
    }
  }

  @override
  Future<void> cacheRaw(String vendorId, Map<String, dynamic> rawJson) async {
    await _box.put(_dataKey(vendorId), jsonEncode(rawJson));
    await _box.put(
      _tsKey(vendorId),
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  Future<void> clear({String? vendorId}) async {
    if (vendorId != null) {
      await _box.delete(_dataKey(vendorId));
      await _box.delete(_tsKey(vendorId));
      return;
    }
    // wipe all vendor entries
    final keys = _box.keys.toList();
    for (final k in keys) {
      if (k is String &&
          (k.startsWith(_InvBoxKeys.dataJsonPrefix.name) ||
              k.startsWith(_InvBoxKeys.updatedAtMillisPrefix.name))) {
        await _box.delete(k);
      }
    }
  }

  @override
  DateTime? lastUpdatedAt(String vendorId) {
    final millis = _box.get(_tsKey(vendorId)) as int?;
    return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  @override
  bool isFresh(String vendorId, {Duration ttl = const Duration(hours: 12)}) {
    final ts = lastUpdatedAt(vendorId);
    if (ts == null) return false;
    return DateTime.now().difference(ts) <= ttl;
  }
}
