part of 'workspace_id_bloc.dart';

@freezed
class WorkspaceIdState with _$WorkspaceIdState {
  const factory WorkspaceIdState.initial() = _Initial;
  const factory WorkspaceIdState.loading() = _Loading;
  const factory WorkspaceIdState.loaded({required Query_MGetWorkspaceId_mGetWorkspace workspaceId}) = _Loaded;
  const factory WorkspaceIdState.error(String message) = _Error;
}
