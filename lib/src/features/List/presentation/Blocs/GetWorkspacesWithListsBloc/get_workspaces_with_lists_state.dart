part of 'get_workspaces_with_lists_bloc.dart';

@freezed
class GetWorkspacesWithListsState with _$GetWorkspacesWithListsState {
  const factory GetWorkspacesWithListsState.loading() = _Loading;
  const factory GetWorkspacesWithListsState.success(
      {required List<Query_WorkspacesWithLists_workspacesWithLists> workspacesWithLists}) = _Success;
  const factory GetWorkspacesWithListsState.error({required String error}) = _Error;
}
