import 'package:bloc/bloc.dart';
import 'package:synclist/src/core/graphql/authgraphql/MobileGetUser.graphql.dart';
import 'package:synclist/src/features/Settings/data/repository/settings_repository.dart';
import 'package:synclist/src/features/Settings/presentation/Blocs/bloc/handler/get_user_handler.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_user_event.dart';
part 'get_user_state.dart';
part 'get_user_bloc.freezed.dart';

class GetUserBloc extends Bloc<GetUserEvent, GetUserState> {
  final SettingsRepository settingsRepository;
  GetUserBloc({required this.settingsRepository}) : super(const GetUserState.loading()) {
    final GetUserHandler getUserHandler = GetUserHandler(settingsRepository: settingsRepository);
    on<GetUserEvent>((event, emit) => getUserHandler.call(event, emit));
  }
}
