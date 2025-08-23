import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/GetWorkspacesWithListsBloc/get_workspaces_with_lists_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetWorkspacesWithListsHandler {
  final ListRepository listRepository;

  GetWorkspacesWithListsHandler({required this.listRepository});
  Future<void> call(GetWorkspacesWithListsEvent event, Emitter<GetWorkspacesWithListsState> emit) async {
    emit(const GetWorkspacesWithListsState.loading());
    try {
      final result = await listRepository.getWorkspacesWithLists();

      // ignore: unrelated_type_equality_checks
      if (result?.hasException ?? false) {
        emit(GetWorkspacesWithListsState.error(
            error: result?.exception?.graphqlErrors.first.message ?? "Bir hata oluştu"));
      } else {
        emit(GetWorkspacesWithListsState.success(workspacesWithLists: result?.parsedData?.workspacesWithLists ?? []));
      }
    } catch (e) {
      emit(GetWorkspacesWithListsState.error(error: "Error fetching data $e"));
    }
  }
}
