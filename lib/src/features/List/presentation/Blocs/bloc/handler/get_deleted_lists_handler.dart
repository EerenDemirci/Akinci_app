import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/bloc/get_deleted_lists_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetDeletedListsHandler {
  final ListRepository listRepository;

  GetDeletedListsHandler({required this.listRepository});
  Future<void> call(GetDeletedListsEvent event, Emitter<GetDeletedListsState> emit) async {
    emit(const GetDeletedListsState.loading());
    try {
      final result = await listRepository.getDeletedLists(event.workspaceId);

      // ignore: unrelated_type_equality_checks
      if (result?.hasException ?? false) {
        emit(GetDeletedListsState.error(message: result?.exception?.graphqlErrors.first.message ?? "Bir hata oluştu"));
      } else {
        final deletedLists = result?.parsedData?.getDeletedLists;
        if (deletedLists != null) {
          emit(GetDeletedListsState.loaded(deletedLists: deletedLists));
        } else {
          emit(const GetDeletedListsState.error(message: "Liste detayları bulunamadı"));
        }
      }
    } catch (e) {
      emit(GetDeletedListsState.error(message: "Error fetching data $e"));
    }
  }
}
