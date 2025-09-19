import 'device_info_export_helper.dart';

class DeviceInfoService {
  Future<String> getFormattedDeviceInfo() async {
    final deviceInfo = await DeviceInfoHelper.getDeviceInfo();
    final deviceName = deviceInfo['deviceName'] ?? '';
    final deviceVersion = deviceInfo['deviceVersion'] ?? '';
    final deviceLanguage = deviceInfo['deviceLanguage'] ?? '';
    return "$deviceName, $deviceVersion, $deviceLanguage";
  }
}
