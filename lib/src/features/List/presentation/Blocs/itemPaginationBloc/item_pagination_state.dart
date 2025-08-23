part of 'item_pagination_bloc.dart';

@freezed
class ItemPaginationState with _$ItemPaginationState {
  const factory ItemPaginationState.initial() = _Initial;
  const factory ItemPaginationState.loading() = _Loading;
  const factory ItemPaginationState.loaded({required Query_ItemPagination_ItemPagination items}) = _Loaded;
  const factory ItemPaginationState.error(String message) = _Error;
}
