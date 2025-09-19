// vehicle_parts_local_ds.dart
// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/part_listing/vehicle_parts_model.dart';

abstract interface class VehiclePartsLocalDataSource {
  VehiclePartsModel? getCached();
  Future<void> cacheRaw(Map<String, dynamic> rawJson);
  Future<void> clear();
  DateTime? lastUpdatedAt();
  bool isFresh({Duration ttl});
}

enum _PartsBoxKeys {
  dataJson, // String
  updatedAtMillis, // int
}

class VehiclePartsLocalDataSourceImpl implements VehiclePartsLocalDataSource {
  static const String _boxName = 'vehicle_parts_category_box';
  late final Box _box;

  VehiclePartsLocalDataSourceImpl._(this._box);

  /// Call this once (e.g., in DI bootstrap) and inject the instance.
  static Future<VehiclePartsLocalDataSourceImpl> create() async {
    await Hive.initFlutter();
    final box = await Hive.openBox(_boxName);
    return VehiclePartsLocalDataSourceImpl._(box);
  }

  @override
  VehiclePartsModel? getCached() {
    final jsonString = _box.get(_PartsBoxKeys.dataJson.name) as String?;
    if (jsonString == null) return null;
    try {
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      return VehiclePartsModel.fromJson(map);
    } catch (_) {
      // Corrupt cache — wipe it
      clear();
      return null;
    }
  }

  @override
  Future<void> cacheRaw(Map<String, dynamic> rawJson) async {
    await _box.put(_PartsBoxKeys.dataJson.name, jsonEncode(rawJson));
    await _box.put(
      _PartsBoxKeys.updatedAtMillis.name,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  Future<void> clear() async {
    await _box.delete(_PartsBoxKeys.dataJson.name);
    await _box.delete(_PartsBoxKeys.updatedAtMillis.name);
  }

  @override
  DateTime? lastUpdatedAt() {
    final millis = _box.get(_PartsBoxKeys.updatedAtMillis.name) as int?;
    return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  @override
  bool isFresh({Duration ttl = const Duration(hours: 12)}) {
    final ts = lastUpdatedAt();
    if (ts == null) return false;
    return DateTime.now().difference(ts) <= ttl;
  }
}
