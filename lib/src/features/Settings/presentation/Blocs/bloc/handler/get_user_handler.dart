import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/workspaceIdBloc/workspace_id_bloc.dart';
import 'package:synclist/src/features/List/presentation/Blocs/getListDetailsBloc/get_list_details_bloc.dart';
import 'package:synclist/src/features/Settings/data/repository/settings_repository.dart';
import 'package:synclist/src/features/Settings/presentation/Blocs/bloc/get_user_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetUserHandler {
  final SettingsRepository settingsRepository;

  GetUserHandler({required this.settingsRepository});
  Future<void> call(GetUserEvent event, Emitter<GetUserState> emit) async {
    emit(const GetUserState.loading());
    try {
      final result = await settingsRepository.getUser();

      // ignore: unrelated_type_equality_checks
      if (result?.hasException ?? false) {
        emit(GetUserState.error(result?.exception?.graphqlErrors.first.message ?? "Bir hata oluştu"));
      } else {
        final user = result?.parsedData?.mobileGetUser;
        if (user != null) {
          emit(GetUserState.loaded(user: user));
        } else {
          emit(const GetUserState.error("Kullanıcı bulunamadı"));
        }
      }
    } catch (e) {
      emit(GetUserState.error("Error fetching data $e"));
    }
  }
}
