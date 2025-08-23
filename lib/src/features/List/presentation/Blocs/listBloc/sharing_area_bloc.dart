import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import '../../models/sharing_area.dart';
import '../../models/shopping_list.dart';
import '../../../../../core/graphql/List/workspaces_list.graphql.dart';
import '../../../../../core/network/config.dart';

part 'sharing_area_event.dart';
part 'sharing_area_state.dart';

class SharingAreaBloc extends Bloc<SharingAreaEvent, SharingAreaState> {
  // Keep track of lists for each area
  final Map<String, List<ShoppingList>> _areaLists = {};

  SharingAreaBloc() : super(const SharingAreaState()) {
    on<LoadSharingAreas>(_onLoadSharingAreas);
    on<SyncWithWorkspaces>(_onSyncWithWorkspaces);
    on<SelectSharingArea>(_onSelectSharingArea);
    on<MoveListToArea>(_onMoveListToArea);
    on<MoveMultipleListsToArea>(_onMoveMultipleListsToArea);
    on<CopyListToArea>(_onCopyListToArea);
    on<CopyMultipleListsToArea>(_onCopyMultipleListsToArea);
    on<DeleteSharingArea>(_onDeleteSharingArea);
    on<AddSharingArea>(_onAddSharingArea);
    on<AddShoppingList>(_onAddShoppingList);
    on<CopyShoppingList>(_onCopyShoppingList);
    on<CopyMultipleShoppingLists>(_onCopyMultipleShoppingLists);
    on<DeleteShoppingList>(_onDeleteShoppingList);
    on<DeleteMultipleShoppingLists>(_onDeleteMultipleShoppingLists);
    on<UpdateShoppingListTitle>(_onUpdateShoppingListTitle);
  }

  void _onLoadSharingAreas(LoadSharingAreas event, Emitter<SharingAreaState> emit) {
    // TODO: Replace with actual API call
    final areas = [
      SharingArea(
        id: '1',
        name: 'Evim',
        users: [],
      ),
    ];

    // Initialize lists for each area
    _areaLists['1'] = [
      ShoppingList(
        id: '1',
        title: 'Ev Alışveriş Listem',
        date: '16 Mayıs',
        users: [],
        totalItems: 23,
        completedItems: 12,
      ),
      ShoppingList(
        id: '2',
        title: 'Ev Market Listesi',
        date: '16 Mayıs',
        users: [],
        totalItems: 15,
        completedItems: 0,
      ),
      ShoppingList(
        id: '3',
        title: 'Ev İhtiyaçları',
        date: '16 Mayıs',
        users: [],
        totalItems: 8,
        completedItems: 3,
      ),
    ];

    _areaLists['2'] = [
      ShoppingList(
        id: '4',
        title: 'Ofis Malzemeleri',
        date: '16 Mayıs',
        users: [],
        totalItems: 12,
        completedItems: 5,
      ),
      ShoppingList(
        id: '5',
        title: 'Ofis Mutfak Listesi',
        date: '16 Mayıs',
        users: [],
        totalItems: 18,
        completedItems: 8,
      ),
    ];

    // Set the first area as selected by default and load its lists
    final defaultArea = areas.first;
    emit(state.copyWith(
      areas: areas,
      selectedAreaId: defaultArea.id,
      lists: _areaLists[defaultArea.id] ?? [],
    ));
  }

  void _onSyncWithWorkspaces(SyncWithWorkspaces event, Emitter<SharingAreaState> emit) {
    if (kDebugMode) {
      print('🔄 SyncWithWorkspaces: received ${event.workspaces.length} workspaces');
      for (final workspace in event.workspaces) {
        print('   📋 Workspace: ${workspace.name} (${workspace.id}) - ${workspace.lists.length} lists');
      }
    }

    // Convert workspace data to SharingArea model
    final areas = event.workspaces
        .map((workspace) => SharingArea(
              id: workspace.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
              name: workspace.name,
              users: workspace.users,
            ))
        .toList();

    // Initialize lists for each area from workspace data
    _areaLists.clear();
    for (final workspace in event.workspaces) {
      final workspaceId = workspace.id ?? DateTime.now().millisecondsSinceEpoch.toString();
      _areaLists[workspaceId] = workspace.lists
          .map((list) => ShoppingList(
                id: list.id,
                title: list.name,
                date: _formatDate(list.createdAt),
                users: workspace.users,
                totalItems: list.progress.toInt(),
                completedItems: (list.progress * 50).round(),
              ))
          .toList();
    }

    if (kDebugMode) {
      print('🔄 _areaLists initialized with: ${_areaLists.keys.toList()}');
      for (final entry in _areaLists.entries) {
        print('   📋 Area ${entry.key}: ${entry.value.length} lists');
      }
    }

    if (areas.isNotEmpty) {
      // Try to keep the current selectedAreaId if it still exists
      String? selectedAreaId = state.selectedAreaId;

      // If current selectedAreaId doesn't exist in new areas, or if there's no current selection,
      // select the first area as default
      if (selectedAreaId == null || !areas.any((area) => area.id == selectedAreaId)) {
        selectedAreaId = areas.first.id;
      }

      if (kDebugMode) {
        print('🔄 SyncWithWorkspaces: preserving selectedAreaId=$selectedAreaId');
        print('   📋 Lists for selectedAreaId: ${(_areaLists[selectedAreaId] ?? []).length}');
      }

      emit(state.copyWith(
        areas: areas,
        selectedAreaId: selectedAreaId,
        lists: _areaLists[selectedAreaId] ?? [],
      ));
    } else {
      emit(state.copyWith(
        areas: [],
        selectedAreaId: null,
        lists: [],
      ));
    }
  }

  void _onSelectSharingArea(SelectSharingArea event, Emitter<SharingAreaState> emit) {
    final selectedLists = _areaLists[event.areaId] ?? [];

    if (kDebugMode) {
      print('🔄 SelectSharingArea: areaId=${event.areaId}, lists count=${selectedLists.length}');
      print('   Available areas in _areaLists: ${_areaLists.keys.toList()}');
    }

    emit(state.copyWith(
      selectedAreaId: event.areaId,
      lists: selectedLists,
    ));
  }

  void _onMoveListToArea(MoveListToArea event, Emitter<SharingAreaState> emit) {
    // TODO: Replace with actual API call to move the list
    final currentAreaId = state.selectedAreaId;
    if (currentAreaId == null) return;

    // Find the list to move
    final listToMove = _areaLists[currentAreaId]?.firstWhere(
      (list) => list.id == event.listId,
      orElse: () => throw Exception('List not found'),
    );
    if (listToMove == null) return;

    // Remove the list from current area
    _areaLists[currentAreaId] = _areaLists[currentAreaId]?.where((list) => list.id != event.listId).toList() ?? [];

    // Add the list to target area
    _areaLists[event.targetAreaId] = [...(_areaLists[event.targetAreaId] ?? []), listToMove];

    // Update the state with current area's lists
    emit(state.copyWith(lists: _areaLists[currentAreaId] ?? []));
  }

  void _onMoveMultipleListsToArea(MoveMultipleListsToArea event, Emitter<SharingAreaState> emit) {
    final currentAreaId = state.selectedAreaId;
    if (currentAreaId == null) return;

    // Find all lists to move
    final listsToMove = _areaLists[currentAreaId]
            ?.where(
              (list) => event.listIds.contains(list.id),
            )
            .toList() ??
        [];

    // Remove lists from current area
    _areaLists[currentAreaId] = _areaLists[currentAreaId]
            ?.where(
              (list) => !event.listIds.contains(list.id),
            )
            .toList() ??
        [];

    // Add lists to target area
    _areaLists[event.targetAreaId] = [
      ...(_areaLists[event.targetAreaId] ?? []),
      ...listsToMove,
    ];

    // Update the state with current area's lists
    emit(state.copyWith(lists: _areaLists[currentAreaId] ?? []));
  }

  void _onDeleteSharingArea(DeleteSharingArea event, Emitter<SharingAreaState> emit) {
    // Remove the area from the list
    final updatedAreas = state.areas.where((area) => area.id != event.areaId).toList();

    // Remove the area's lists
    _areaLists.remove(event.areaId);

    // If the deleted area was selected, select the first remaining area
    String? newSelectedAreaId = state.selectedAreaId;
    if (state.selectedAreaId == event.areaId) {
      newSelectedAreaId = updatedAreas.isNotEmpty ? updatedAreas.first.id : null;
    }

    // Update state
    emit(state.copyWith(
      areas: updatedAreas,
      selectedAreaId: newSelectedAreaId,
      lists: newSelectedAreaId != null ? (_areaLists[newSelectedAreaId] ?? []) : [],
    ));
  }

  void _onAddSharingArea(AddSharingArea event, Emitter<SharingAreaState> emit) {
    // Generate a new unique ID (in a real app, this would come from the backend)
    final newId = DateTime.now().millisecondsSinceEpoch.toString();

    // Create new sharing area
    final newArea = SharingArea(
      id: newId,
      name: event.name,
      users: [], // Initially empty as it's a new area
    );

    // Add to areas list
    final updatedAreas = [...state.areas, newArea];

    // Initialize empty list for the new area
    _areaLists[newId] = [];

    // Update state and select the new area
    emit(state.copyWith(
      areas: updatedAreas,
      selectedAreaId: newId,
      lists: [],
    ));
  }

  void _onAddShoppingList(AddShoppingList event, Emitter<SharingAreaState> emit) {
    // Generate a new unique ID (in a real app, this would come from the backend)
    final newId = DateTime.now().millisecondsSinceEpoch.toString();

    // Create new shopping list
    final newList = ShoppingList(
      id: newId,
      title: event.title,
      date: '${DateTime.now().day} ${_getMonthName(DateTime.now().month)}',
      users: [], // Initially empty as it's a new list
      totalItems: 0,
      completedItems: 0,
    );

    // Add to area's lists
    final currentLists = _areaLists[event.areaId] ?? [];
    _areaLists[event.areaId] = [newList, ...currentLists];

    // Update state if this is the currently selected area
    if (state.selectedAreaId == event.areaId) {
      emit(state.copyWith(lists: _areaLists[event.areaId] ?? []));
    }
  }

  void _onCopyShoppingList(CopyShoppingList event, Emitter<SharingAreaState> emit) {
    final currentAreaId = state.selectedAreaId;
    if (currentAreaId == null) return;

    // Find the list to copy
    final listToCopy = _areaLists[currentAreaId]?.firstWhere(
      (list) => list.id == event.listId,
      orElse: () => throw Exception('List not found'),
    );
    if (listToCopy == null) return;

    // Generate a new unique ID for the copy
    final newId = DateTime.now().millisecondsSinceEpoch.toString();

    // Create a copy of the list with a new ID and modified title
    final copiedList = ShoppingList(
      id: newId,
      title: '${listToCopy.title} (Kopya)',
      date: '${DateTime.now().day} ${_getMonthName(DateTime.now().month)}',
      users: [], // Reset shared users for the copy
      totalItems: listToCopy.totalItems,
      completedItems: listToCopy.completedItems,
    );

    // Add the copy to the current area
    _areaLists[currentAreaId] = [copiedList, ...(_areaLists[currentAreaId] ?? [])];

    // Update state
    emit(state.copyWith(lists: _areaLists[currentAreaId] ?? []));
  }

  void _onCopyMultipleShoppingLists(CopyMultipleShoppingLists event, Emitter<SharingAreaState> emit) {
    final currentAreaId = state.selectedAreaId;
    if (currentAreaId == null) return;

    // Find all lists to copy
    final listsToCopy = _areaLists[currentAreaId]
            ?.where(
              (list) => event.listIds.contains(list.id),
            )
            .toList() ??
        [];

    // Create copies of all selected lists
    final copiedLists = listsToCopy.map((list) {
      final newId = DateTime.now().millisecondsSinceEpoch.toString();
      return ShoppingList(
        id: newId,
        title: '${list.title} (Kopya)',
        date: '${DateTime.now().day} ${_getMonthName(DateTime.now().month)}',
        users: [], // Reset shared users for the copy
        totalItems: list.totalItems,
        completedItems: list.completedItems,
      );
    }).toList();

    // Add all copies to the current area
    _areaLists[currentAreaId] = [...copiedLists, ...(_areaLists[currentAreaId] ?? [])];

    // Update state
    emit(state.copyWith(lists: _areaLists[currentAreaId] ?? []));
  }

  void _onDeleteShoppingList(DeleteShoppingList event, Emitter<SharingAreaState> emit) {
    final currentAreaId = state.selectedAreaId;
    if (currentAreaId == null) return;

    // Remove the list from current area
    _areaLists[currentAreaId] = _areaLists[currentAreaId]?.where((list) => list.id != event.listId).toList() ?? [];

    // Update state
    emit(state.copyWith(lists: _areaLists[currentAreaId] ?? []));
  }

  void _onDeleteMultipleShoppingLists(DeleteMultipleShoppingLists event, Emitter<SharingAreaState> emit) {
    final currentAreaId = state.selectedAreaId;
    if (currentAreaId == null) return;

    // Remove the lists from current area
    _areaLists[currentAreaId] =
        _areaLists[currentAreaId]?.where((list) => !event.listIds.contains(list.id)).toList() ?? [];

    // Update state
    emit(state.copyWith(lists: _areaLists[currentAreaId] ?? []));
  }

  void _onUpdateShoppingListTitle(UpdateShoppingListTitle event, Emitter<SharingAreaState> emit) {
    final currentAreaId = state.selectedAreaId;
    if (currentAreaId == null) return;

    // Find the list to update
    final listIndex = _areaLists[currentAreaId]?.indexWhere((list) => list.id == event.listId) ?? -1;
    if (listIndex == -1) return;

    // Create a new list with the updated title
    final updatedList = _areaLists[currentAreaId]![listIndex].copyWith(title: event.newTitle);

    // Create a new list to trigger state update
    final updatedLists = List<ShoppingList>.from(_areaLists[currentAreaId] ?? []);
    updatedLists[listIndex] = updatedList;

    // Update both the cached lists and the state
    _areaLists[currentAreaId] = updatedLists;
    emit(state.copyWith(lists: updatedLists));
  }

  void _onCopyListToArea(CopyListToArea event, Emitter<SharingAreaState> emit) {
    // TODO: Replace with actual API call to copy the list
    final currentAreaId = state.selectedAreaId;
    if (currentAreaId == null) return;

    // Find the list to copy
    final listToCopy = _areaLists[currentAreaId]?.firstWhere(
      (list) => list.id == event.listId,
      orElse: () => throw Exception('List not found'),
    );
    if (listToCopy == null) return;

    // Generate a new unique ID for the copy
    final newId = DateTime.now().millisecondsSinceEpoch.toString();

    // Create a copy of the list with a new ID and modified title
    final copiedList = ShoppingList(
      id: newId,
      title: '${listToCopy.title} (Kopya)',
      date: '${DateTime.now().day} ${_getMonthName(DateTime.now().month)}',
      users: [], // Reset shared users for the copy
      totalItems: listToCopy.totalItems,
      completedItems: listToCopy.completedItems,
    );

    // Add the copy to the target area
    _areaLists[event.targetAreaId] = [copiedList, ...(_areaLists[event.targetAreaId] ?? [])];

    // Update the state if the target area is currently selected
    if (state.selectedAreaId == event.targetAreaId) {
      emit(state.copyWith(lists: _areaLists[event.targetAreaId] ?? []));
    }
  }

  void _onCopyMultipleListsToArea(CopyMultipleListsToArea event, Emitter<SharingAreaState> emit) {
    final currentAreaId = state.selectedAreaId;
    if (currentAreaId == null) return;

    // Find all lists to copy
    final listsToCopy = _areaLists[currentAreaId]
            ?.where(
              (list) => event.listIds.contains(list.id),
            )
            .toList() ??
        [];

    // Create copies of all selected lists
    final copiedLists = listsToCopy.map((list) {
      final newId = DateTime.now().millisecondsSinceEpoch.toString();
      return ShoppingList(
        id: newId,
        title: '${list.title} (Kopya)',
        date: '${DateTime.now().day} ${_getMonthName(DateTime.now().month)}',
        users: [], // Reset shared users for the copy
        totalItems: list.totalItems,
        completedItems: list.completedItems,
      );
    }).toList();

    // Add all copies to the target area
    _areaLists[event.targetAreaId] = [...copiedLists, ...(_areaLists[event.targetAreaId] ?? [])];

    // Update the state if the target area is currently selected
    if (state.selectedAreaId == event.targetAreaId) {
      emit(state.copyWith(lists: _areaLists[event.targetAreaId] ?? []));
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '${DateTime.now().day} ${_getMonthName(DateTime.now().month)}';
    return '${date.day} ${_getMonthName(date.month)}';
  }

  String _getMonthName(int month) {
    switch (month) {
      case 1:
        return 'Ocak';
      case 2:
        return 'Şubat';
      case 3:
        return 'Mart';
      case 4:
        return 'Nisan';
      case 5:
        return 'Mayıs';
      case 6:
        return 'Haziran';
      case 7:
        return 'Temmuz';
      case 8:
        return 'Ağustos';
      case 9:
        return 'Eylül';
      case 10:
        return 'Ekim';
      case 11:
        return 'Kasım';
      case 12:
        return 'Aralık';
      default:
        return '';
    }
  }
}
