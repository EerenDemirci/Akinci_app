import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/itemPaginationBloc/item_pagination_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemPaginationHandler {
  final ListRepository listRepository;

  ItemPaginationHandler({required this.listRepository});
  Future<void> call(ItemPaginationEvent event, Emitter<ItemPaginationState> emit) async {
    emit(const ItemPaginationState.loading());
    try {
      final result = await listRepository.getItemPagination(event.search, event.page, event.size, event.workspaceId);

      // ignore: unrelated_type_equality_checks
      if (result?.hasException ?? false) {
        emit(ItemPaginationState.error(result?.exception?.graphqlErrors.first.message ?? "Bir hata oluştu"));
      } else {
        final items = result?.parsedData?.ItemPagination;
        if (items != null) {
          emit(ItemPaginationState.loaded(items: items));
        } else {
          emit(const ItemPaginationState.error("Liste detayları bulunamadı"));
        }
      }
    } catch (e) {
      emit(ItemPaginationState.error("Error fetching data $e"));
    }
  }
}
