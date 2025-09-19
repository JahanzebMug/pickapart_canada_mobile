// ignore_for_file: depend_on_referenced_packages
import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:picksapart/features/common/user-profile/data/model/garage/garage_profiles_model.dart';

abstract interface class GarageProfilesLocalDataSource {
  GarageProfilesModel? getCached(String accountId);
  Future<void> cacheModel(String accountId, GarageProfilesModel model);
  Future<void> clearAccount(String accountId);
  Future<void> clearAll();
}

class GarageProfilesLocalDataSourceImpl
    implements GarageProfilesLocalDataSource {
  static const String _boxName = 'garage_profiles_box_v2';
  late final Box _box;

  GarageProfilesLocalDataSourceImpl._(this._box);

  static Future<GarageProfilesLocalDataSourceImpl> create() async {
    await Hive.initFlutter();
    final box = await Hive.openBox(_boxName);
    return GarageProfilesLocalDataSourceImpl._(box);
  }

  String _keyFor(String accountId) => 'acc:$accountId';

  @override
  GarageProfilesModel? getCached(String accountId) {
    final jsonString = _box.get(_keyFor(accountId)) as String?;
    if (jsonString == null) return null;
    try {
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      return GarageProfilesModel.fromJson(map);
    } catch (_) {
      _box.delete(_keyFor(accountId));
      return null;
    }
  }

  @override
  Future<void> cacheModel(String accountId, GarageProfilesModel model) async {
    await _box.put(_keyFor(accountId), jsonEncode(model.toJson()));
  }

  @override
  Future<void> clearAccount(String accountId) async {
    await _box.delete(_keyFor(accountId));
  }

  @override
  Future<void> clearAll() async {
    await _box.clear();
  }
}
