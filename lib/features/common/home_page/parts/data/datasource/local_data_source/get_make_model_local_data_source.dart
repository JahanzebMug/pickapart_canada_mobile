// vehicle_make_model_local_ds.dart
import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:picksapart/features/common/home_page/parts/data/model/vehicle_make_model.dart';

abstract interface class VehicleMakeModelLocalDataSource {
  VehicleModelResponse? getCached();
  Future<void> cache(VehicleModelResponse model);
  Future<void> clear();
  DateTime? lastUpdatedAt();
  bool isFresh({Duration ttl});
}

enum _VehicleBoxKeys {
  dataJson, // String
  updatedAtMillis, // int
}

class VehicleMakeModelLocalDataSourceImpl
    implements VehicleMakeModelLocalDataSource {
  static const String _boxName = 'vehicle_make_model_box';
  late final Box _box;

  VehicleMakeModelLocalDataSourceImpl._(this._box);

  /// Call once (e.g., in DI init) to create the instance.
  static Future<VehicleMakeModelLocalDataSourceImpl> create() async {
    // Safe to call multiple times; Hive guards init internally.
    await Hive.initFlutter();
    final box = await Hive.openBox(_boxName);
    return VehicleMakeModelLocalDataSourceImpl._(box);
  }

  @override
  VehicleModelResponse? getCached() {
    final jsonString = _box.get(_VehicleBoxKeys.dataJson.name) as String?;
    if (jsonString == null) return null;
    try {
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      return VehicleModelResponse.fromJson(map);
    } catch (_) {
      // Corrupt cache -> clear it and treat as no cache
      clear();
      return null;
    }
  }

  @override
  Future<void> cache(VehicleModelResponse model) async {
    // Requires model.toJson(). If you don't have it, add an extension or encoder.
    final jsonString = jsonEncode((model as dynamic).toJson());
    await _box.put(_VehicleBoxKeys.dataJson.name, jsonString);
    await _box.put(
      _VehicleBoxKeys.updatedAtMillis.name,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  @override
  Future<void> clear() async {
    await _box.delete(_VehicleBoxKeys.dataJson.name);
    await _box.delete(_VehicleBoxKeys.updatedAtMillis.name);
  }

  @override
  DateTime? lastUpdatedAt() {
    final millis = _box.get(_VehicleBoxKeys.updatedAtMillis.name) as int?;
    if (millis == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(millis);
  }

  @override
  bool isFresh({Duration ttl = const Duration(hours: 12)}) {
    final ts = lastUpdatedAt();
    if (ts == null) return false;
    return DateTime.now().difference(ts) <= ttl;
  }
}
