import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

import '../../features/Connectivity/presentation/bloc/network_bloc.dart';
import '../../features/Connectivity/presentation/bloc/network_event.dart';

class NetworkHelper {
  static StreamSubscription<List<ConnectivityResult>>? _subscription;

  static Future<void> observeNetwork() async {
    _subscription ??= Connectivity().onConnectivityChanged.listen(_handleResults);

    final initialResults = await Connectivity().checkConnectivity();
    _handleResults(initialResults);
  }

  static void _handleResults(List<ConnectivityResult> results) {
    final hasConnection = results.any((result) => result != ConnectivityResult.none);

    NetworkBloc().add(NetworkNotify(isConnected: hasConnection));
  }

  static Future<void> dispose() async {
    await _subscription?.cancel();
    _subscription = null;
  }
}
