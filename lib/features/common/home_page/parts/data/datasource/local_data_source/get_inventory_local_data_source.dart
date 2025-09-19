import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:picksapart/features/common/home_page/parts/data/model/inventry_category_model.dart';

abstract interface class InventoryCategoryLocalDataSource {
  InventoryCategoryModel? getCached();
  Future<void> cacheRaw(Map<String, dynamic> rawJson);
  Future<void> clear();
  DateTime? lastUpdatedAt();
  bool isFresh({Duration ttl});
}

enum _InvBoxKeys {
  dataJson, // String (encoded Map)
  updatedAtMillis, // int
}

class InventoryCategoryLocalDataSourceImpl
    implements InventoryCategoryLocalDataSource {
  static const String _boxName = 'inventory_category_box';
  late final Box _box;

  InventoryCategoryLocalDataSourceImpl._(this._box);

  /// Call once during DI init
  static Future<InventoryCategoryLocalDataSourceImpl> create() async {
    await Hive.initFlutter();
    final box = await Hive.openBox(_boxName);
    return InventoryCategoryLocalDataSourceImpl._(box);
  }

  @override
  InventoryCategoryModel? getCached() {
    final jsonString = _box.get(_InvBoxKeys.dataJson.name) as String?;
    if (jsonString == null) return null;
    try {
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      return InventoryCategoryModel.fromJson(map);
    } catch (_) {
      // Corrupt cache – clear and treat as empty
      clear();
      return null;
    }
  }

  @override
  Future<void> cacheRaw(Map<String, dynamic> rawJson) async {
    await _box.put(_InvBoxKeys.dataJson.name, jsonEncode(rawJson));
    await _box.put(
      _InvBoxKeys.updatedAtMillis.name,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  Future<void> clear() async {
    await _box.delete(_InvBoxKeys.dataJson.name);
    await _box.delete(_InvBoxKeys.updatedAtMillis.name);
  }

  @override
  DateTime? lastUpdatedAt() {
    final millis = _box.get(_InvBoxKeys.updatedAtMillis.name) as int?;
    return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  @override
  bool isFresh({Duration ttl = const Duration(hours: 12)}) {
    final ts = lastUpdatedAt();
    if (ts == null) return false;
    return DateTime.now().difference(ts) <= ttl;
  }
}
