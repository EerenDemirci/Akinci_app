part of 'get_deleted_lists_bloc.dart';

@freezed
class GetDeletedListsEvent with _$GetDeletedListsEvent {
  const factory GetDeletedListsEvent.getDeletedLists(String workspaceId) = _GetDeletedLists;
}
