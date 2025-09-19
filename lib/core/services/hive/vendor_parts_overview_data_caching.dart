//================== VENDOR CACHE (standalone) ==================
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/shared/vendor_all_parts_model.dart';

class VendorPartsOverviewDataCache {
  // You can change this box name if you like
  static const String defaultBoxName = '_vendor_cache';

  // Keys inside this vendor box
  static const String _kPartsJson = 'parts_json';
  static const String _kUpdatedAt = 'updated_at_millis';

  final Box _box;

  VendorPartsOverviewDataCache._(this._box);

  /// Factory to open the vendor box and return an instance
  static Future<VendorPartsOverviewDataCache> create(
      {String boxName = defaultBoxName}) async {
    // Hive.initFlutter() is already called elsewhere in your app
    final box = await Hive.openBox(boxName);
    return VendorPartsOverviewDataCache._(box);
  }

  // Helper: return a deep-ish copy of the input map with only top 3 items in 'data'
  Map<String, dynamic> _pruneToTopThree(Map<String, dynamic> jsonMap) {
    final pruned = Map<String, dynamic>.from(jsonMap);
    final list = (jsonMap['data'] as List? ?? []);
    // Keep only first 3 entries (or less)
    pruned['data'] = list.length > 3 ? list.take(3).toList() : list;
    return pruned;
  }

  //-------------- SAVE from a parsed JSON map --------------
  Future<void> saveFromJsonMap(Map<String, dynamic> jsonMap) async {
    // IMPORTANT: Only store top 3 parts in cache to save memory.
    final pruned = _pruneToTopThree(jsonMap);
    final raw = jsonEncode(pruned);

    await _box.put(_kPartsJson, raw);
    await _box.put(_kUpdatedAt, DateTime.now().millisecondsSinceEpoch);

    if (kDebugMode) {
      debugPrint(
          "💾 VendorPartsOverviewDataCache: Saved ${raw.length} chars to local DB (pruned to top 3).");
      if (pruned['data'] is List) {
        debugPrint(
            "💾 VendorPartsOverviewDataCache: Cached ${(pruned['data'] as List).length} parts.");
      }
    }
  }

  //-------------- SAVE from model (requires model.toJson) --------------
  Future<void> saveFromModel(VendorAllPartsModel model) async {
    // Convert to json, then prune to top 3 before storing
    final full = model.toJson();
    final pruned = _pruneToTopThree(full);
    final raw = jsonEncode(pruned);

    await _box.put(_kPartsJson, raw);
    await _box.put(_kUpdatedAt, DateTime.now().millisecondsSinceEpoch);

    if (kDebugMode) {
      debugPrint(
          "💾 VendorPartsOverviewDataCache: Saved from model (${raw.length} chars, top 3 only).");
    }
  }

  //-------------- LOAD with optional TTL --------------
  VendorAllPartsModel? load({int? ttlMinutes}) {
    try {
      if (ttlMinutes != null) {
        final ts = _box.get(_kUpdatedAt) as int?;
        if (ts != null) {
          final last = DateTime.fromMillisecondsSinceEpoch(ts);
          final age = DateTime.now().difference(last).inMinutes;
          if (age > ttlMinutes) {
            debugPrint(
                "⛔ VendorPartsOverviewDataCache: Cache expired ($age mins old).");
            return null;
          }
        }
      }

      final raw = _box.get(_kPartsJson) as String?;
      if (raw == null || raw.isEmpty) {
        debugPrint("📂 VendorPartsOverviewDataCache: No cache found.");
        return null;
      }

      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      debugPrint(
          "📂 VendorPartsOverviewDataCache: Loaded ${raw.length} chars from local DB.");
      if (decoded['data'] is List) {
        debugPrint(
            "📂 VendorPartsOverviewDataCache: Loaded ${(decoded['data'] as List).length} parts (cached).");
      }

      return VendorAllPartsModel.fromJson(decoded);
    } catch (e) {
      debugPrint("❌ VendorPartsOverviewDataCache: Error reading cache: $e");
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
