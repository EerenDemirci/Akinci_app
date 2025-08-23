import 'dart:async';

import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/GetWorkspacesWithListsBloc/get_workspaces_with_lists_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';
import '../../../../core/functions/resetbloc.dart';
import '../../../../core/graphql/Sub/SubscribeListUpdates.graphql.dart';
import '../widgets/list_item.dart';
import '../widgets/list_app_bar.dart';
import '../widgets/list_selection_bottom_sheet.dart';
import '../widgets/sharing_areas_dialog.dart';
import '../notifications/selection_mode_notification.dart';
import '../Blocs/listBloc/sharing_area_bloc.dart';
import '../models/list_websocket_response.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  bool _isSelectionMode = false;
  final Set<String> _selectedItems = {};
  StreamSubscription<QueryResult<Subscription_SubscribeListUpdates>>? socketSubscription;
  String? _currentWorkspaceId; // Track current workspace ID for socket

  @override
  void initState() {
    super.initState();
    // Load workspaces data
    resetBloc(context);

    context.read<GetWorkspacesWithListsBloc>().add(const GetWorkspacesWithListsEvent.getWorkspacesWithLists());
  }

  @override
  void dispose() {
    socketSubscription?.cancel();
    super.dispose();
  }

  void _stopSocketListening() {
    socketSubscription?.cancel();
    socketSubscription = null;
    if (kDebugMode) {
      print('🔌 Socket connection stopped');
    }
  }

  void _handleListWebSocketUpdate(ListWebsocketResponse listResponse) {
    // Handle list updates from WebSocket
    // You can add your logic here to update the UI or refresh data
    if (kDebugMode) {
      print('🔄 Handling list update for: ${listResponse.name}');
    }

    // Example: Refresh workspace data to get updated list information
    context.read<GetWorkspacesWithListsBloc>().add(const GetWorkspacesWithListsEvent.getWorkspacesWithLists());
  }

  void _startSocketListening() {
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      final sharingAreaState = context.read<SharingAreaBloc>().state;
      if (sharingAreaState.selectedAreaId == null) {
        print('⚠️ Socket: WorkspaceId not found, retrying in 2 seconds...');
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) _startSocketListening();
        });
        return;
      }

      // Check if workspace has changed
      if (_currentWorkspaceId != sharingAreaState.selectedAreaId) {
        if (kDebugMode) {
          print('🔄 Workspace changed from $_currentWorkspaceId to ${sharingAreaState.selectedAreaId}');
        }

        // Stop current socket connection
        _stopSocketListening();

        // Update current workspace ID
        _currentWorkspaceId = sharingAreaState.selectedAreaId;
      }

      // Start new socket connection if not already connected
      if (socketSubscription == null) {
        final repository = ListRepository();
        final stream = repository.getListUpdates(sharingAreaState.selectedAreaId!);
        socketSubscription = stream.listen((onData) {
          print('📡 Socket data received: ${onData.data?["subscribeListUpdates"]}');

          // Parse WebSocket data using the new model
          if (onData.data?["subscribeListUpdates"] != null) {
            try {
              final websocketData = onData.data!["subscribeListUpdates"] as Map<String, dynamic>;

              // Debug: Print the raw data structure to identify the issue
              if (kDebugMode) {
                print('🔍 Raw websocket data structure:');
                websocketData.forEach((key, value) {
                  print('   $key: $value (${value.runtimeType})');
                });
              }

              final listResponse = ListWebsocketResponse.fromJson(websocketData);

              if (kDebugMode) {
                print('📋 Parsed list: ${listResponse.name} (ID: ${listResponse.id})');
                print('   👤 Creator: ${listResponse.creator.firstname} ${listResponse.creator.lastname}');
                print(
                    '   📊 Progress: ${listResponse.progressDouble}% (${listResponse.itemsBoughtInt}/${listResponse.itemCountInt} items)');
                print('   🕒 Created: ${listResponse.createdAtParsed}');
                print('   ✅ Is Active: ${listResponse.isActiveBool}');
              }

              // Handle the WebSocket update - you can add your logic here
              _handleListWebSocketUpdate(listResponse);
            } catch (e, stackTrace) {
              if (kDebugMode) {
                print('❌ Error parsing WebSocket data: $e');
                print('📚 Stack trace: $stackTrace');
              }
            }
          }
        });

        if (kDebugMode) {
          print('🔌 Socket connection started for workspace: ${sharingAreaState.selectedAreaId}');
        }
      }
    });
  }

  void _toggleSelectionMode(bool value) {
    setState(() {
      _isSelectionMode = value;
      if (!value) {
        _selectedItems.clear();
      }
    });
    SelectionModeNotification(value).dispatch(context);
  }

  void _toggleItemSelection(String id) {
    setState(() {
      if (_selectedItems.contains(id)) {
        _selectedItems.remove(id);
      } else {
        _selectedItems.add(id);
      }
    });
  }

  void _handleDelete() async {
    if (kDebugMode) {
      print('🗑️ _handleDelete called for multiple lists');
    }

    final sharingState = context.read<SharingAreaBloc>().state;
    final workspaceId = sharingState.selectedAreaId;
    final listIds = _selectedItems.toList();

    if (workspaceId == null || listIds.isEmpty) {
      if (kDebugMode) {
        print('❌ Cannot delete: workspaceId=$workspaceId, listIds=$listIds');
      }
      return;
    }

    try {
      if (kDebugMode) {
        print('🔥 Calling deleteListMulti with workspaceId: $workspaceId, listIds: $listIds');
      }

      final result = await ListRepository().deleteListMulti(workspaceId, listIds);

      if (result?.hasException == false) {
        if (kDebugMode) {
          print('✅ Multi delete successful');
        }

        // Refresh workspace data to remove the deleted lists
        // ignore: use_build_context_synchronously
        context.read<GetWorkspacesWithListsBloc>().add(const GetWorkspacesWithListsEvent.getWorkspacesWithLists());

        setState(() {
          _selectedItems.clear();
          _isSelectionMode = false;
        });
        // ignore: use_build_context_synchronously
        SelectionModeNotification(false).dispatch(context);

        // Show success message
        // ignore: use_build_context_synchronously
        customToastNotification(context, LocaleKeys.listsSuccessfullyDeleted.tr(), ToastificationType.success);

        if (kDebugMode) {
          print('🔄 Multiple lists workspace refresh triggered');
        }
      } else {
        if (kDebugMode) {
          print('❌ Multi delete failed: ${result?.exception}');
        }
        // ignore: use_build_context_synchronously
        customToastNotification(context, LocaleKeys.deleteFailed.tr(), ToastificationType.error);
      }
    } catch (e) {
      if (kDebugMode) {
        print('💥 Exception during multi delete: $e');
      }
      // ignore: use_build_context_synchronously
      customToastNotification(context, LocaleKeys.deleteFailed.tr(), ToastificationType.error);
    }
  }

  void _handleCopy() {
    if (kDebugMode) {
      print('🎉 _handleCopy called for multiple lists');
    }

    // This method will be called after copy operation is completed
    // Refresh workspace data to show the copied lists
    context.read<GetWorkspacesWithListsBloc>().add(const GetWorkspacesWithListsEvent.getWorkspacesWithLists());

    setState(() {
      _selectedItems.clear();
      _isSelectionMode = false;
    });
    SelectionModeNotification(false).dispatch(context);

    // Show success message
    // ignore: use_build_context_synchronously
    customToastNotification(context, LocaleKeys.listsSuccessfullyCopied.tr(), ToastificationType.success);

    if (kDebugMode) {
      print('🔄 Multiple lists workspace refresh triggered');
    }
  }

  void _handleMove() {
    setState(() {
      _selectedItems.clear();
      _isSelectionMode = false;
    });
    SelectionModeNotification(false).dispatch(context);
  }

  void _handleTitleUpdate(String listId, String newTitle) {
    // Add event to update list title
    context.read<SharingAreaBloc>().add(UpdateShoppingListTitle(
          listId: listId,
          newTitle: newTitle,
        ));
    // Force rebuild the list
    setState(() {});
  }

  void _handleSingleDelete(String listId) {
    // Add event to delete single list
    context.read<SharingAreaBloc>().add(DeleteShoppingList(listId));
  }

  void _handleSingleCopy(String listId) {
    if (kDebugMode) {
      print('🎉 _handleSingleCopy called with listId: $listId');
    }

    // This method will be called after copy operation is completed
    // Refresh workspace data to show the copied list
    context.read<GetWorkspacesWithListsBloc>().add(const GetWorkspacesWithListsEvent.getWorkspacesWithLists());

    // Show success message
    // ignore: use_build_context_synchronously
    customToastNotification(context, LocaleKeys.listSuccessfullyCopied.tr(), ToastificationType.success);

    if (kDebugMode) {
      print('🔄 Workspace refresh triggered');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ListAppBar(
        isSelectionMode: _isSelectionMode,
        onSelectionModeChanged: _toggleSelectionMode,
      ),
      floatingActionButton: _isSelectionMode
          ? const SizedBox.shrink()
          : BlocBuilder<SharingAreaBloc, SharingAreaState>(
              builder: (context, state) {
                if (state.areas.isEmpty) return const SizedBox.shrink();

                return FloatingActionButton(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999.r),
                  ),
                  backgroundColor: AdaptiveTheme.of(context).theme.primaryColor,
                  foregroundColor: AdaptiveTheme.of(context).theme.colorScheme.onPrimary,
                  onPressed: () {
                    final controller = TextEditingController();
                    showDialog(
                      context: context,
                      builder: (dialogContext) => AlertDialog(
                        title: Text(LocaleKeys.addList.tr()),
                        content: TextField(
                          controller: controller,
                          autofocus: true,
                          decoration: InputDecoration(
                            hintText: LocaleKeys.listName.tr(),
                            border: OutlineInputBorder(),
                          ),
                          onSubmitted: (value) {
                            if (value.isNotEmpty && state.selectedAreaId != null) {
                              context.read<SharingAreaBloc>().add(
                                    AddShoppingList(
                                      title: value,
                                      areaId: state.selectedAreaId!,
                                    ),
                                  );
                              Navigator.pop(dialogContext);
                            }
                          },
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            child: Text(LocaleKeys.giveUp.tr()),
                          ),
                          TextButton(
                            onPressed: () {
                              if (controller.text.isNotEmpty && state.selectedAreaId != null) {
                                ListRepository().createList(controller.text, state.selectedAreaId!).then((value) {
                                  if (value?.hasException == false) {
                                    // Refresh workspace data to include the new list
                                    // ignore: use_build_context_synchronously
                                    context
                                        .read<GetWorkspacesWithListsBloc>()
                                        .add(const GetWorkspacesWithListsEvent.getWorkspacesWithLists());
                                    // ignore: use_build_context_synchronously
                                    Navigator.pop(dialogContext);
                                  }
                                });
                              }
                            },
                            child: Text(LocaleKeys.add.tr()),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Icon(Icons.add),
                );
              },
            ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<GetWorkspacesWithListsBloc, GetWorkspacesWithListsState>(
            listener: (context, state) {
              state.maybeWhen(
                success: (workspacesWithLists) {
                  // Sync workspace data with SharingAreaBloc
                  context.read<SharingAreaBloc>().add(SyncWithWorkspaces(workspacesWithLists));
                },
                orElse: () {},
              );
            },
          ),
          BlocListener<SharingAreaBloc, SharingAreaState>(
            listener: (context, state) {
              // Check if workspace has changed and restart socket connection
              if (state.selectedAreaId != null && _currentWorkspaceId != state.selectedAreaId) {
                if (kDebugMode) {
                  print('🔄 BlocListener: Workspace changed from $_currentWorkspaceId to ${state.selectedAreaId}');
                }
                _startSocketListening();
              }
            },
          ),
        ],
        child: BlocBuilder<GetWorkspacesWithListsBloc, GetWorkspacesWithListsState>(
          builder: (context, state) {
            return state.maybeWhen(
              orElse: () => const SizedBox.shrink(),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error) => Center(child: Text(error)),
              success: (workspacesWithLists) {
                if (workspacesWithLists.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.folder_shared_outlined,
                          size: 100.r,
                          // ignore: deprecated_member_use
                          color: AdaptiveTheme.of(context).theme.primaryColor.withOpacity(0.5),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          LocaleKeys.noSharingArea.tr(),
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                            color: AdaptiveTheme.of(context).theme.textTheme.bodyLarge?.color,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        ElevatedButton.icon(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              backgroundColor: Colors.transparent,
                              isScrollControlled: true,
                              enableDrag: true,
                              showDragHandle: false,
                              constraints: BoxConstraints(
                                maxHeight: MediaQuery.of(context).size.height * 0.95,
                              ),
                              builder: (context) => const SharingAreasBottomSheet(),
                            );
                          },
                          icon: Icon(Icons.add, size: 24.r),
                          label: Text(
                            LocaleKeys.shareAreaAdd.tr(),
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                // Find the correct workspace based on selected area ID
                final selectedAreaId = context.read<SharingAreaBloc>().state.selectedAreaId;
                final selectedWorkspace = workspacesWithLists.firstWhere(
                  (workspace) => workspace.id == selectedAreaId,
                  orElse: () => workspacesWithLists.first,
                );

                if (kDebugMode) {
                  print(
                      '📋 Selected workspace: ${selectedWorkspace.name} (${selectedWorkspace.id}) - ${selectedWorkspace.lists.length} lists in workspace data');
                }

                return BlocBuilder<SharingAreaBloc, SharingAreaState>(
                  builder: (context, sharingState) {
                    if (kDebugMode) {
                      print(
                          '🔄 SharingState - SelectedAreaId: ${sharingState.selectedAreaId}, Lists count: ${sharingState.lists.length}');
                    }

                    // Check if the current workspace has no lists in sharing state
                    if (sharingState.lists.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 120.r,
                              height: 120.r,
                              decoration: BoxDecoration(
                                // ignore: deprecated_member_use
                                color: AdaptiveTheme.of(context).theme.colorScheme.primary.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.format_list_bulleted_outlined,
                                size: 60.r,
                                color: AdaptiveTheme.of(context).theme.colorScheme.primary,
                              ),
                            ),
                            SizedBox(height: 24.h),
                            Text(
                              LocaleKeys.noListCreated.tr(),
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                color: AdaptiveTheme.of(context).theme.textTheme.displayLarge?.color,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              LocaleKeys.noListCreatedHint.tr(),
                              style: TextStyle(
                                fontSize: 14.sp,
                                color:
                                    AdaptiveTheme.of(context).theme.textTheme.bodyLarge?.color?.withValues(alpha: 0.7),
                              ),
                            ),
                            SizedBox(height: 32.h),
                            Container(
                              padding: EdgeInsets.all(16.r),
                              decoration: BoxDecoration(
                                color: AdaptiveTheme.of(context).theme.colorScheme.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.lightbulb_outline,
                                    color: AdaptiveTheme.of(context).theme.colorScheme.primary,
                                    size: 24.r,
                                  ),
                                  SizedBox(width: 12.w),
                                  Text(
                                    LocaleKeys.noListCreatedHint2.tr(),
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: AdaptiveTheme.of(context).theme.textTheme.bodyLarge?.color,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return Stack(
                      children: [
                        ListView.builder(
                          padding: EdgeInsets.only(
                            left: 16.w,
                            right: 16.w,
                            top: 16.h,
                            bottom: _isSelectionMode && _selectedItems.isNotEmpty ? 200.h : 16.h,
                          ),
                          itemCount: sharingState.lists.length,
                          itemBuilder: (context, index) {
                            final list = sharingState.lists[index];
                            return GestureDetector(
                              onTap: () {
                                if (_isSelectionMode) {
                                  _toggleItemSelection(list.id);
                                } else {
                                  context.push('/list-detail/${list.id}');
                                }
                              },
                              child: () {
                                // Find the correct workspace based on selected area ID
                                final selectedWorkspace = workspacesWithLists.firstWhere(
                                  (workspace) => workspace.id == sharingState.selectedAreaId,
                                  orElse: () => workspacesWithLists.first,
                                );

                                if (kDebugMode) {
                                  print(
                                      '🔍 Looking for list ${list.id} in workspace: ${selectedWorkspace.name} (${selectedWorkspace.id})');
                                }

                                final workspaceList =
                                    selectedWorkspace.lists.where((wsList) => wsList.id == list.id).firstOrNull;

                                if (kDebugMode) {
                                  print('   📋 Found list: ${workspaceList != null}');
                                }

                                // If the list is not found in workspace data, skip this item
                                if (workspaceList == null) return const SizedBox.shrink();

                                return ListItem(
                                  list: workspaceList,
                                  isSelectionMode: _isSelectionMode,
                                  isSelected: _selectedItems.contains(list.id),
                                  onTitleUpdate: _handleTitleUpdate,
                                  onDelete: _handleSingleDelete,
                                  onCopy: _handleSingleCopy,
                                  users: list.users,
                                );
                              }(),
                            );
                          },
                        ),
                        if (_isSelectionMode && _selectedItems.isNotEmpty)
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: ListSelectionBottomSheet(
                              selectedCount: _selectedItems.length,
                              selectedListIds: _selectedItems.toList(),
                              onDelete: _handleDelete,
                              onCopy: _handleCopy,
                              onMove: _handleMove,
                            ),
                          ),
                      ],
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
