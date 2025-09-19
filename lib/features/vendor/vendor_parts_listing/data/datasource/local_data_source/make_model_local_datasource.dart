// vehicle_make_model_local_ds.dart
import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:picksapart/features/vendor/vendor_parts_listing/data/model/part_listing/vehicle_make_model.dart';

abstract interface class VendorVehicleMakeModelLocalDataSource {
  VehicleMakeModel? getCached();
  Future<void> cache(VehicleMakeModel model);
  Future<void> clear();
  DateTime? lastUpdatedAt();
  bool isFresh({Duration ttl});
}

enum _VehicleBoxKeys {
  dataJson, // String
  updatedAtMillis, // int
}

class VendorVehicleMakeModelLocalDataSourceImpl
    implements VendorVehicleMakeModelLocalDataSource {
  static const String _boxName = 'vendor_vehicle_make_model_box';
  late final Box _box;

  VendorVehicleMakeModelLocalDataSourceImpl._(this._box);


  static Future<VendorVehicleMakeModelLocalDataSourceImpl> create() async {
  
    await Hive.initFlutter();
    final box = await Hive.openBox(_boxName);
    return VendorVehicleMakeModelLocalDataSourceImpl._(box);
  }

  @override
  VehicleMakeModel? getCached() {
    final jsonString = _box.get(_VehicleBoxKeys.dataJson.name) as String?;
    if (jsonString == null) return null;
    try {
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      return VehicleMakeModel.fromJson(map);
    } catch (_) {
      
      clear();
      return null;
    }
  }

  @override
  Future<void> cache(VehicleMakeModel model) async {
   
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
