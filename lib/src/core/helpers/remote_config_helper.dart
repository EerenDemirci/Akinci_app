import 'package:firebase_remote_config/firebase_remote_config.dart';

class RemoteConfigHelper {
  static final RemoteConfigHelper _instance = RemoteConfigHelper._internal();
  factory RemoteConfigHelper() => _instance;
  RemoteConfigHelper._internal();

  Future<void> initialize() async {
    try {
      await FirebaseRemoteConfig.instance.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: const Duration(seconds: 30),
        ),
      );

      // Set default values to prevent errors if fetch fails
      await FirebaseRemoteConfig.instance.setDefaults({
        'canCreateInform': false,
        'canSeeSignup': false,
      });

      // Attempt to fetch and activate with error handling
      final fetchResult =
          await FirebaseRemoteConfig.instance.fetchAndActivate();

      // Log the fetch result for debugging
      print('Remote Config Fetch Result: $fetchResult');
    } catch (e) {
      rethrow;
    }
  }

  String getString(String key) {
    return FirebaseRemoteConfig.instance.getString(key);
  }

  int getInt(String key) {
    return FirebaseRemoteConfig.instance.getInt(key);
  }

  bool getBool(String key) {
    return FirebaseRemoteConfig.instance.getBool(key);
  }

  bool canCreateInform() {
    return getBool('canCreateInform');
  }

  bool canSeeSignup() {
    return getBool('canSeeSignup');
  }
}
