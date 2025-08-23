import 'package:connectivity_plus/connectivity_plus.dart';

import '../../features/Connectivity/presentation/bloc/network_bloc.dart';
import '../../features/Connectivity/presentation/bloc/network_event.dart';

class NetworkHelper {
  static void observeNetwork() {
    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      if (result.contains(ConnectivityResult.none)) {
        NetworkBloc().add(NetworkNotify());
      } else {
        NetworkBloc().add(NetworkNotify(isConnected: true));
      }
    });
  }
}
