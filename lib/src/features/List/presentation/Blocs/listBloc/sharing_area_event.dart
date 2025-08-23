part of 'sharing_area_bloc.dart';

abstract class SharingAreaEvent extends Equatable {
  const SharingAreaEvent();

  @override
  List<Object> get props => [];
}

class LoadSharingAreas extends SharingAreaEvent {}

class SyncWithWorkspaces extends SharingAreaEvent {
  final List<Query_WorkspacesWithLists_workspacesWithLists> workspaces;

  const SyncWithWorkspaces(this.workspaces);

  @override
  List<Object> get props => [workspaces];
}

class SelectSharingArea extends SharingAreaEvent {
  final String areaId;

  const SelectSharingArea(this.areaId);

  @override
  List<Object> get props => [areaId];
}

class MoveListToArea extends SharingAreaEvent {
  final String listId;
  final String targetAreaId;

  const MoveListToArea({
    required this.listId,
    required this.targetAreaId,
  });

  @override
  List<Object> get props => [listId, targetAreaId];
}

class MoveMultipleListsToArea extends SharingAreaEvent {
  final List<String> listIds;
  final String targetAreaId;

  const MoveMultipleListsToArea({
    required this.listIds,
    required this.targetAreaId,
  });

  @override
  List<Object> get props => [listIds, targetAreaId];
}

class DeleteSharingArea extends SharingAreaEvent {
  final String areaId;

  const DeleteSharingArea(this.areaId);

  @override
  List<Object> get props => [areaId];
}

class AddSharingArea extends SharingAreaEvent {
  final String name;

  const AddSharingArea(this.name);

  @override
  List<Object> get props => [name];
}

class AddShoppingList extends SharingAreaEvent {
  final String title;
  final String areaId;

  const AddShoppingList({
    required this.title,
    required this.areaId,
  });

  @override
  List<Object> get props => [title, areaId];
}

class CopyShoppingList extends SharingAreaEvent {
  final String listId;

  const CopyShoppingList(this.listId);

  @override
  List<Object> get props => [listId];
}

class CopyMultipleShoppingLists extends SharingAreaEvent {
  final List<String> listIds;

  const CopyMultipleShoppingLists(this.listIds);

  @override
  List<Object> get props => [listIds];
}

class DeleteShoppingList extends SharingAreaEvent {
  final String listId;

  const DeleteShoppingList(this.listId);

  @override
  List<Object> get props => [listId];
}

class DeleteMultipleShoppingLists extends SharingAreaEvent {
  final List<String> listIds;

  const DeleteMultipleShoppingLists(this.listIds);

  @override
  List<Object> get props => [listIds];
}

class UpdateShoppingListTitle extends SharingAreaEvent {
  final String listId;
  final String newTitle;

  const UpdateShoppingListTitle({
    required this.listId,
    required this.newTitle,
  });

  @override
  List<Object> get props => [listId, newTitle];
}

class CopyListToArea extends SharingAreaEvent {
  final String listId;
  final String targetAreaId;

  const CopyListToArea({
    required this.listId,
    required this.targetAreaId,
  });

  @override
  List<Object> get props => [listId, targetAreaId];
}

class CopyMultipleListsToArea extends SharingAreaEvent {
  final List<String> listIds;
  final String targetAreaId;

  const CopyMultipleListsToArea({
    required this.listIds,
    required this.targetAreaId,
  });

  @override
  List<Object> get props => [listIds, targetAreaId];
}
