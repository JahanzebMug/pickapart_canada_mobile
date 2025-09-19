// ignore_for_file: avoid_print

import 'package:hive_flutter/hive_flutter.dart';
import 'package:picksapart/core/helper/loggers.dart';

enum MainBoxKeys {
  email,
  firsName,
  lastName,
  isLogin,
  isAdmin,
  token,
  type,
  accId,
  isVisitOnbooarding,
  userPhone,
  isUserRegistered,
  isVerified,
  normalUserProfileImage,

  garageId,

  // ========== USER PROFILE STATES

  stateId,
  doerAccId,
  note,
  reason,
  stateCode,
  stateName,

  /// ======= vendor
  vendorId,
  partListingCache,
  isOverviewFetched,
  liveDataUrl,
  totalVendorAccount,
}

mixin class MainBoxMixin {
  static Box? mainBox;

  static Future<void> initHive(
      {required String prefixBox, required String boxName}) async {
    await Hive.initFlutter();
    mainBox = await Hive.openBox('$prefixBox$boxName');
  }

  Future<void> addData<T>(MainBoxKeys key, T value) async {
    await mainBox?.put(key.name, value);
  }

  Future<void> removeData(MainBoxKeys key) async {
    await mainBox?.delete(key.name);
  }

  T getData<T>(MainBoxKeys key) => mainBox?.get(key.name) as T;

  Future<void> logoutBox() async {
    /// Clear the box
    removeData(MainBoxKeys.isLogin);
    removeData(MainBoxKeys.isAdmin);
    // removeData(MainBoxKeys.email);
    removeData(MainBoxKeys.token);
    removeData(MainBoxKeys.type);
    removeData(MainBoxKeys.garageId);
    removeData(MainBoxKeys.firsName);
    removeData(MainBoxKeys.lastName);
    removeData(MainBoxKeys.userPhone);
    removeData(MainBoxKeys.normalUserProfileImage);
    removeData(MainBoxKeys.liveDataUrl);
    // removeData(MainBoxKeys.accId);
  }

  Future<void> closeBox({bool isUnitTest = false}) async {
    try {
      if (mainBox != null) {
        await mainBox?.close();
        await mainBox?.deleteFromDisk();
      }
    } catch (e, _) {
      log.e(e.toString());
    }
  }
}
