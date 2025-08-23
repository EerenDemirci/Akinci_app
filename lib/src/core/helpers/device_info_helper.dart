import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:uuid/uuid.dart' as uuid;

class DeviceInfoHelper {
  static AndroidDeviceInfo? _androidInfo;
  static IosDeviceInfo? _iosInfo;
  Future<AndroidDeviceInfo> getAndroidInfo() async {
    final deviceInfo = DeviceInfoPlugin();
    return deviceInfo.androidInfo;
  }

  Future<IosDeviceInfo> getIosInfo() async {
    final deviceInfo = DeviceInfoPlugin();
    return deviceInfo.iosInfo;
  }

  Future<void> init() async {
    if (Platform.isAndroid) {
      _androidInfo = await getAndroidInfo();
    } else if (Platform.isIOS) {
      _iosInfo = await getIosInfo();
    }
  }

  String getDeviceModel() {
    try {
      if (Platform.isAndroid) {
        return _androidInfo!.model;
      } else if (Platform.isIOS) {
        return _iosInfo!.model;
      } else {
        return "Unknown";
      }
    } catch (e) {
      return "Unknown";
    }
  }

  String getSystemName() {
    if (Platform.isAndroid) {
      return "Android";
    } else if (Platform.isIOS) {
      return "iOS";
    } else {
      return "Unknown";
    }
  }

  String getDeviceName() {
    try {
      if (Platform.isAndroid) {
        return _androidInfo!.model;
      } else if (Platform.isIOS) {
        return _iosInfo!.name;
      } else {
        return "Unknown";
      }
    } catch (e) {
      return "Unknown";
    }
  }

  String getDeviceVersion() {
    try {
      if (Platform.isAndroid) {
        return _androidInfo!.version.release;
      } else if (Platform.isIOS) {
        return _iosInfo!.systemVersion;
      } else {
        return '0.0';
      }
    } catch (e) {
      return '0.0';
    }
  }

  Future<String> getDeviceId() async {
    try {
      final deviceId = await Config.storage.read(key: 'cozmerDeviceId');
      if (deviceId != null && deviceId.isNotEmpty) {
        return deviceId;
      }
      final uuID = const uuid.Uuid().v4();
      if (Platform.isIOS) {
        await Config.storage.write(key: 'cozmerDeviceId', value: _iosInfo!.identifierForVendor ?? uuID);
        return _iosInfo!.identifierForVendor ?? uuID;
      } else {
        await Config.storage.write(key: 'cozmerDeviceId', value: uuID);
        return uuID;
      }
    } catch (e) {
      return "Unknown";
    }
  }

  String getDeviceBrand() {
    try {
      if (Platform.isAndroid) {
        return _androidInfo!.brand;
      } else if (Platform.isIOS) {
        return "Apple";
      } else {
        return "Unknown";
      }
    } catch (e) {
      return "Unknown";
    }
  }

  bool isRealDevice() {
    try {
      if (Platform.isAndroid) {
        return _androidInfo!.isPhysicalDevice;
      } else if (Platform.isIOS) {
        return _iosInfo!.isPhysicalDevice;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  String getManufacturer() {
    try {
      if (Platform.isAndroid) {
        return _androidInfo!.manufacturer;
      } else if (Platform.isIOS) {
        return "Apple";
      } else {
        return "Unknown";
      }
    } catch (e) {
      return "Unknown";
    }
  }

  Future<Map<String, dynamic>> getDeviceInfoDetails() async {
    final deviceInfo = <String, dynamic>{};
    deviceInfo['DeviceId'] = await getDeviceId(); // String unique device id UUID v4
    deviceInfo['Platform'] = getSystemName(); // String platform name
    deviceInfo['Model'] = getDeviceModel(); // String device model
    deviceInfo['Manufacturer'] = getManufacturer(); // String device manufacturer
    deviceInfo['OsVersion'] = getDeviceVersion(); // String device os version
    deviceInfo['DeviceName'] = getDeviceName(); // String device name
    deviceInfo['DeviceBrand'] = getDeviceBrand(); // String device brand
    deviceInfo['IsPhysical'] = isRealDevice(); // bool is physical device
    return deviceInfo;
  }

  // Future<void> updateDeviceInfo() async {
  //   await AuthService().updateDeviceInfo(
  //     appVersion: Config.appBuildNumber,
  //     deviceId: await getDeviceId(),
  //     osVersion: getDeviceVersion(),
  //     platform: getSystemName(),
  //   );
  // }
}
