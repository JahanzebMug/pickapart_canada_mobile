import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/shared/vendor_all_parts_model.dart';

class VendorPartsAllPartsDataCache {
  static const String defaultBoxName = '_vendor_cache';
  static const String _kPartsJson = 'parts_json';
  static const String _kUpdatedAt = 'updated_at_millis';
  static const int _maxCacheItems = 10;

  final Box _box;

  VendorPartsAllPartsDataCache._(this._box);

  static Future<VendorPartsAllPartsDataCache> create(
      {String boxName = defaultBoxName}) async {
    final box = await Hive.openBox(boxName);
    return VendorPartsAllPartsDataCache._(box);
  }

  Map<String, dynamic> _pruneToMax(Map<String, dynamic> jsonMap) {
    final pruned = Map<String, dynamic>.from(jsonMap);
    final list = (jsonMap['data'] as List? ?? []);
    pruned['data'] = list.length > _maxCacheItems
        ? list.take(_maxCacheItems).toList()
        : list;
    return pruned;
  }

  Future<void> saveFromJsonMap(Map<String, dynamic> jsonMap) async {
    final pruned = _pruneToMax(jsonMap);
    final raw = jsonEncode(pruned);
    await _box.put(_kPartsJson, raw);
    await _box.put(_kUpdatedAt, DateTime.now().millisecondsSinceEpoch);
    if (kDebugMode) {
      debugPrint(
          "💾 VendorPartsAllPartsDataCache: Saved ${raw.length} chars to local DB (top $_maxCacheItems).");
      if (pruned['data'] is List) {
        debugPrint(
            "💾 VendorPartsAllPartsDataCache: Cached ${(pruned['data'] as List).length} parts.");
      }
    }
  }

  Future<void> saveFromModel(VendorAllPartsModel model) async {
    final full = model.toJson();
    final pruned = _pruneToMax(full);
    final raw = jsonEncode(pruned);
    await _box.put(_kPartsJson, raw);
    await _box.put(_kUpdatedAt, DateTime.now().millisecondsSinceEpoch);
    if (kDebugMode) {
      debugPrint(
          "💾 VendorPartsAllPartsDataCache: Saved from model (${raw.length} chars, top $_maxCacheItems).");
    }
  }

  VendorAllPartsModel? load({int? ttlMinutes}) {
    try {
      if (ttlMinutes != null) {
        final ts = _box.get(_kUpdatedAt) as int?;
        if (ts != null) {
          final last = DateTime.fromMillisecondsSinceEpoch(ts);
          final age = DateTime.now().difference(last).inMinutes;
          if (age > ttlMinutes) {
            debugPrint(
                "⛔ VendorPartsAllPartsDataCache: Cache expired ($age mins old).");
            return null;
          }
        }
      }
      final raw = _box.get(_kPartsJson) as String?;
      if (raw == null || raw.isEmpty) {
        debugPrint("📂 VendorPartsAllPartsDataCache: No cache found.");
        return null;
      }
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      debugPrint(
          "📂 VendorPartsAllPartsDataCache: Loaded ${raw.length} chars from local DB.");
      if (decoded['data'] is List) {
        debugPrint(
            "📂 VendorPartsAllPartsDataCache: Loaded ${(decoded['data'] as List).length} parts (cached).");
      }
      return VendorAllPartsModel.fromJson(decoded);
    } catch (e) {
      debugPrint("❌ VendorPartsAllPartsDataCache: Error reading cache: $e");
      return null;
    }
  }

  DateTime? lastUpdated() {
    final ts = _box.get(_kUpdatedAt) as int?;
    return ts == null ? null : DateTime.fromMillisecondsSinceEpoch(ts);
  }

  Future<void> clear() async {
    await _box.delete(_kPartsJson);
    await _box.delete(_kUpdatedAt);
  }

  Future<void> close() async {
    await _box.close();
  }
}
