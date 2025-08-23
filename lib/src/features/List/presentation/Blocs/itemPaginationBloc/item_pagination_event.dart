part of 'item_pagination_bloc.dart';

@freezed
class ItemPaginationEvent with _$ItemPaginationEvent {
  const factory ItemPaginationEvent.getItemPagination({required String? search, required int page, required int size, required String workspaceId}) = _FetchItems;
}