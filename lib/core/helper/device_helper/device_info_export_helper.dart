// device_info_helper.dart
// This file uses conditional imports so that:
// - On web: device_info_helper_web.dart is used
// - On other platforms: device_info_helper_mobile.dart is used

export 'device_helper_mobile.dart'
    if (dart.library.html) 'device_helper_web.dart';
