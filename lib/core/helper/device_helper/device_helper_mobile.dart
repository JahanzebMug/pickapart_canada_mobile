// device_info_helper_mobile.dart
// ignore_for_file: deprecated_member_use

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class DeviceInfoHelper {
  static Future<Map<String, String>> getDeviceInfo() async {
    String deviceName = 'Unknown';
    String deviceVersion = 'Unknown';
    String deviceLanguage = WidgetsBinding.instance.window.locale.languageCode;

    try {
      final deviceInfo = DeviceInfoPlugin();
      if (defaultTargetPlatform == TargetPlatform.android) {
        final androidInfo = await deviceInfo.androidInfo;
        deviceName = androidInfo.model;
        deviceVersion = androidInfo.version.release;
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        final iosInfo = await deviceInfo.iosInfo;
        deviceName = iosInfo.name;
        deviceVersion = iosInfo.systemVersion;
      }
    } catch (e) {
      // Handle exceptions gracefully
      deviceName = 'Unknown';
      deviceVersion = 'Unknown';
    }

    return {
      'deviceName': deviceName,
      'deviceVersion': deviceVersion,
      'deviceLanguage': deviceLanguage,
    };
  }
}
