part of 'workspace_id_bloc.dart';

@freezed
class WorkspaceIdEvent with _$WorkspaceIdEvent {
  const factory WorkspaceIdEvent.getWorkspaceId(String workspaceId) = _GetWorkspaceId;
}