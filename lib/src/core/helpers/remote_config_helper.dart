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
      // Internet bağlantısı yoksa hata vermeden devam et
      try {
        final fetchResult =
            await FirebaseRemoteConfig.instance.fetchAndActivate().timeout(
          const Duration(seconds: 10),
          onTimeout: () => false,
        );

        // Log the fetch result for debugging
        print('Remote Config Fetch Result: $fetchResult');
      } catch (e) {
        // Internet bağlantısı yoksa veya timeout olursa sessizce devam et
        print('Remote Config fetch failed (likely no internet): $e');
        // Default değerler zaten set edildi, uygulama devam edebilir
      }
    } catch (e) {
      // Kritik olmayan hata, uygulamanın başlamasını engelleme
      print('Remote Config initialization error (non-critical): $e');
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
