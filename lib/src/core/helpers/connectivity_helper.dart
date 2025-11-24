import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:device_info_plus/device_info_plus.dart';

import '../../features/Connectivity/presentation/bloc/network_bloc.dart';
import '../../features/Connectivity/presentation/bloc/network_event.dart';

class NetworkHelper {
  static StreamSubscription<List<ConnectivityResult>>? _subscription;
  static bool? _isIOSRealDevice;

  static Future<bool> _isIOSRealDeviceCheck() async {
    if (_isIOSRealDevice != null) return _isIOSRealDevice!;
    
    try {
      if (Platform.isIOS) {
        final deviceInfo = DeviceInfoPlugin();
        final iosInfo = await deviceInfo.iosInfo;
        _isIOSRealDevice = iosInfo.isPhysicalDevice;
        return _isIOSRealDevice!;
      }
    } catch (e) {
      // Hata durumunda false döndür (simülatör olarak kabul et)
      _isIOSRealDevice = false;
    }
    return false;
  }

  static Future<void> observeNetwork() async {
    // iOS gerçek cihazlarda network kontrolü çalışmıyor
    // Bu durumda direkt uygulamayı açıyoruz
    final isIOSRealDevice = await _isIOSRealDeviceCheck();
    
    if (isIOSRealDevice) {
      // iOS gerçek cihazlarda network kontrolünü bypass et
      // Direkt uygulamayı aç, gerçek internet kontrolü ilk API çağrısında yapılacak
      NetworkBloc().add(NetworkNotify(isConnected: true));
      return;
    }

    // Diğer platformlarda normal network kontrolü yap
    // İlk kontrolü yap
    await _checkInternetConnection();

    // Connectivity değişikliklerini dinle
    _subscription ??= Connectivity().onConnectivityChanged.listen(
      (List<ConnectivityResult> results) async {
        // Ağ bağlantısı varsa, gerçek internet erişimini kontrol et
        final hasNetwork = results.any((result) => result != ConnectivityResult.none);
        if (hasNetwork) {
          await _checkInternetConnection();
        } else {
          // Ağ bağlantısı yoksa direkt olarak bağlantı yok olarak işaretle
          NetworkBloc().add(NetworkNotify(isConnected: false));
        }
      },
    );
  }

  static Future<void> _checkInternetConnection() async {
    try {
      // iOS gerçek cihazlarda network kontrolü çalışmıyor
      // Bu durumda direkt uygulamayı açıyoruz, gerçek internet kontrolü ilk API çağrısında yapılacak
      final isIOSRealDevice = await _isIOSRealDeviceCheck();
      
      if (isIOSRealDevice) {
        // iOS gerçek cihazlarda network kontrolünü bypass et
        // Direkt uygulamayı aç, gerçek internet kontrolü ilk API çağrısında yapılacak
        NetworkBloc().add(NetworkNotify(isConnected: true));
        return;
      }

      // Diğer platformlarda (Android, Simülatör) normal network kontrolü yap
      final connectivityResults = await Connectivity().checkConnectivity();
      final hasNetwork = connectivityResults.any((result) => result != ConnectivityResult.none);
      
      if (!hasNetwork) {
        NetworkBloc().add(NetworkNotify(isConnected: false));
        return;
      }

      // Gerçek internet erişimini kontrol et
      final connectionChecker = InternetConnectionChecker.createInstance(
        checkInterval: const Duration(seconds: 1),
        checkTimeout: const Duration(seconds: 3),
      );
      
      // hasConnection bir Future<bool>, direkt await kullan
      bool hasInternet = false;
      try {
        hasInternet = await connectionChecker.hasConnection
            .timeout(
              const Duration(seconds: 5),
              onTimeout: () => false,
            );
      } catch (e) {
        // Hata durumunda false döndür
        hasInternet = false;
      }

      NetworkBloc().add(NetworkNotify(isConnected: hasInternet));
    } catch (e) {
      // iOS gerçek cihazlarda hata alırsak bile uygulamayı aç
      final isIOSRealDevice = await _isIOSRealDeviceCheck();
      if (isIOSRealDevice) {
        NetworkBloc().add(NetworkNotify(isConnected: true));
      } else {
        NetworkBloc().add(NetworkNotify(isConnected: false));
      }
    }
  }

  static Future<void> dispose() async {
    await _subscription?.cancel();
    _subscription = null;
  }
}
