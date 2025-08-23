import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/workspaceIdBloc/workspace_id_bloc.dart';
import 'package:synclist/src/features/List/presentation/Blocs/getListDetailsBloc/get_list_details_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetWorkspaceIdHandler {
  final ListRepository listRepository;

  GetWorkspaceIdHandler({required this.listRepository});
  Future<void> call(WorkspaceIdEvent event, Emitter<WorkspaceIdState> emit) async {
    emit(const WorkspaceIdState.loading());
    try {
      final result = await listRepository.getWorkspaceId(event.workspaceId);

      // ignore: unrelated_type_equality_checks
      if (result?.hasException ?? false) {
        emit(WorkspaceIdState.error(result?.exception?.graphqlErrors.first.message ?? "Bir hata oluştu"));
      } else {
        final workspaceId = result?.parsedData?.mGetWorkspace;
        if (workspaceId != null) {
          emit(WorkspaceIdState.loaded(workspaceId: workspaceId));
        } else {
          emit(const WorkspaceIdState.error("Liste detayları bulunamadı"));
        }
      }
    } catch (e) {
      emit(WorkspaceIdState.error("Error fetching data $e"));
    }
  }
}
