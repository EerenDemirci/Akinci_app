import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/src/core/graphql/List/workspaces_list.graphql.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'list_header.dart';
import 'list_progress.dart';
import 'list_edit_bottom_sheet.dart';
import 'list_move_bottom_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Blocs/listBloc/sharing_area_bloc.dart';

class ListItem extends StatelessWidget {
  final Query_WorkspacesWithLists_workspacesWithLists_lists list;
  final bool isSelectionMode;
  final bool isSelected;
  final Function(String, String) onTitleUpdate;
  final Function(String) onDelete;
  final Function(String) onCopy;
  final List<Query_WorkspacesWithLists_workspacesWithLists_users> users;

  const ListItem({
    super.key,
    required this.list,
    this.isSelectionMode = false,
    this.isSelected = false,
    required this.onTitleUpdate,
    required this.onDelete,
    required this.onCopy,
    required this.users,
  });

  String _formatDate(DateTime? date) {
    if (date == null) return '';

    final formatter = DateFormat('dd MMMM yyyy', 'tr_TR');
    return formatter.format(date);
  }

  void _showEditBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocBuilder<SharingAreaBloc, SharingAreaState>(
        builder: (context, state) {
          return ListEditBottomSheet(
            listId: list.id,
            listTitle: list.name,
            workspaceId: state.selectedAreaId!,
            onCopy: () {
              onCopy(list.id);
            },
            onMove: () {
              Navigator.pop(context);
              _showMoveBottomSheet(context);
            },
            onDelete: () {
              ListRepository().deleteList(state.selectedAreaId!, list.id).then((value) {
                if (value?.hasException == false) {
                  // ignore: use_build_context_synchronously
                  Navigator.pop(context);
                  onDelete(list.id);
                }
              });
            },
            onDone: () => Navigator.pop(context),
            onTitleChanged: (newTitle) {
              onTitleUpdate(list.id, newTitle);
            },
          );
        },
      ),
    );
  }

  void _showMoveBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ListMoveBottomSheet(
        listId: list.id,
        onBack: () => _showEditBottomSheet(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: theme.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: isSelectionMode
            ? Border.all(
                color: isSelected ? theme.theme.colorScheme.primary : theme.theme.dividerColor,
                width: 2.w,
              )
            : null,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: ListHeader(
                    title: list.name,
                    date: _formatDate(list.createdAt),
                    avatarUrls: users.map((e) => '${Config.fileUrl}${e.user.avatar ?? ''}').toList(),
                    onMoreTap: isSelectionMode ? null : () => _showEditBottomSheet(context),
                    trailing: isSelectionMode
                        ? Container(
                            width: 24.w,
                            height: 24.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected ? theme.theme.colorScheme.primary : theme.theme.dividerColor,
                                width: 2.w,
                              ),
                              color: isSelected ? theme.theme.colorScheme.primary : Colors.transparent,
                            ),
                            child: isSelected
                                ? Icon(
                                    Icons.check,
                                    size: 16.r,
                                    color: Colors.white,
                                  )
                                : null,
                          )
                        : null,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            ListProgress(
              completed: list.itemsBought.toInt(),
              total: list.itemCount.toInt(),
              percentage: list.progress,
            ),
          ],
        ),
      ),
    );
  }
}
