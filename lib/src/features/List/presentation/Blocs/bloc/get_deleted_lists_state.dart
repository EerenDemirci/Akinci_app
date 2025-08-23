part of 'get_deleted_lists_bloc.dart';

@freezed
class GetDeletedListsState with _$GetDeletedListsState {
  const factory GetDeletedListsState.loading() = _Loading;
  const factory GetDeletedListsState.loaded({required List<Query_GetDeletedLists_getDeletedLists>? deletedLists}) =
      _Loaded;
  const factory GetDeletedListsState.error({required String message}) = _Error;
}
