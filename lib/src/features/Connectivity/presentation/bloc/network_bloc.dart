import 'package:synclist/src/features/Connectivity/presentation/bloc/network_event.dart';
import 'package:synclist/src/features/Connectivity/presentation/bloc/network_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/connectivity_helper.dart';

class NetworkBloc extends Bloc<NetworkEvent, NetworkState> {
  NetworkBloc._() : super(NetworkInitial()) {
    on<NetworkObserve>(_observe);
    on<NetworkNotify>(_notifyStatus);
  }

  static final NetworkBloc _instance = NetworkBloc._();

  factory NetworkBloc() => _instance;

  Future<void> _observe(NetworkObserve event, Emitter<NetworkState> emit) async {
    await NetworkHelper.observeNetwork();
  }

  void _notifyStatus(NetworkNotify event, Emitter<NetworkState> emit) {
    emit(event.isConnected ? NetworkSuccess() : NetworkFailure());
  }
}
