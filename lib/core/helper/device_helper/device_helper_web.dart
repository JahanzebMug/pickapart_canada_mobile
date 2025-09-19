// // ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'package:flutter/widgets.dart';
import 'dart:html' as html;

class DeviceInfoHelper {
  static Future<Map<String, String>> getDeviceInfo() async {
    String deviceName = 'Unknown';
    String deviceVersion = 'Unknown';
    String deviceLanguage = WidgetsBinding.instance.window.locale.languageCode;

    try {
      // This code will only be included on the web
      final userAgent = html.window.navigator.userAgent;
      deviceName = _getBrowserName(userAgent);
      deviceVersion = _getBrowserVersion(userAgent);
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

  static String _getBrowserName(String userAgent) {
    if (userAgent.contains('Chrome')) return 'Chrome';
    if (userAgent.contains('Firefox')) return 'Firefox';
    if (userAgent.contains('Safari') && !userAgent.contains('Chrome')) {
      return 'Safari';
    }
    if (userAgent.contains('Edge')) return 'Edge';
    if (userAgent.contains('Opera') || userAgent.contains('OPR')) {
      return 'Opera';
    }
    return 'Unknown';
  }

  static String _getBrowserVersion(String userAgent) {
    final versionMatch =
        RegExp(r'(?:(Chrome|Firefox|Safari|Edge|OPR)/([\d.]+))')
            .firstMatch(userAgent);
    return versionMatch != null
        ? versionMatch.group(2) ?? 'Unknown'
        : 'Unknown';
  }
}


// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use


