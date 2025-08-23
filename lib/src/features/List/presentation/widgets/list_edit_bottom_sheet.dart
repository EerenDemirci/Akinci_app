import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/GetWorkspacesWithListsBloc/get_workspaces_with_lists_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../gen/easy_localization_generator.dart';
import 'list_copy_bottom_sheet.dart';

class ListEditBottomSheet extends StatefulWidget {
  final String listId;
  final String listTitle;
  final String workspaceId;
  final VoidCallback onCopy;
  final VoidCallback onMove;
  final VoidCallback onDelete;
  final VoidCallback onDone;
  final ValueChanged<String>? onTitleChanged;

  const ListEditBottomSheet({
    super.key,
    required this.listId,
    required this.listTitle,
    required this.workspaceId,
    required this.onCopy,
    required this.onMove,
    required this.onDelete,
    required this.onDone,
    this.onTitleChanged,
  });

  @override
  State<ListEditBottomSheet> createState() => _ListEditBottomSheetState();
}

class _ListEditBottomSheetState extends State<ListEditBottomSheet> {
  late TextEditingController _titleController;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.listTitle);
    _titleController.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _hasChanges = _titleController.text != widget.listTitle;
    });
  }

  void _handleDone() {
    if (_hasChanges && widget.onTitleChanged != null) {
      ListRepository().renameList(widget.listId, _titleController.text, widget.workspaceId).then((value) {
        if (value?.hasException != true) {
          // ignore: use_build_context_synchronously
          context.read<GetWorkspacesWithListsBloc>().add(GetWorkspacesWithListsEvent.getWorkspacesWithLists());
        }
      });
    }
    widget.onDone();
  }

  void _handleCopy() {
    Navigator.pop(context);
    _showCopyBottomSheet(context);
  }

  void _showCopyBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ListCopyBottomSheet(
        listId: widget.listId,
        onBack: (String destinationAreaId) async {
          if (kDebugMode) {
            print('📥 ListEditBottomSheet onBack called with: $destinationAreaId');
          }
          // Execute the original copy callback with destination area ID
          if (destinationAreaId.isNotEmpty) {
            if (kDebugMode) {
              print('✅ Calling widget.onCopy()');
            }
            widget.onCopy();
          } else {
            if (kDebugMode) {
              print('❌ destinationAreaId is empty, not calling onCopy');
            }
          }
        },
      ),
    );
  }

  void _handleMove() {
    widget.onMove();
  }

  void _handleDelete() {
    widget.onDelete();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                LocaleKeys.editList.tr(),
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.theme.textTheme.displayLarge?.color,
                ),
              ),
              TextButton(
                onPressed: _handleDone,
                child: Text(
                  LocaleKeys.okey.tr(),
                  style: TextStyle(
                    color: theme.theme.colorScheme.primary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          TextField(
            controller: _titleController,
            maxLines: 2,
            minLines: 1,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: theme.theme.textTheme.displayLarge?.color,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: theme.theme.scaffoldBackgroundColor,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: theme.theme.colorScheme.primary,
                  width: 1.w,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: theme.theme.colorScheme.primary,
                  width: 1.w,
                ),
              ),
            ),
          ),
          SizedBox(height: 24.h),
          _buildOption(
            context: context,
            icon: AssetSvg.copy.svg(),
            label: LocaleKeys.copyList.tr(),
            onTap: _handleCopy,
          ),
          Divider(height: 10.h, color: theme.theme.dividerColor),
          _buildOption(
            context: context,
            icon: AssetSvg.deleted.svg(),
            label: LocaleKeys.deleteList.tr(),
            onTap: _handleDelete,
            isDestructive: true,
          ),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }

  Widget _buildOption({
    required BuildContext context,
    required SvgPicture icon,
    required String label,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final theme = AdaptiveTheme.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: Row(
          children: [
            icon,
            SizedBox(width: 16.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: isDestructive ? theme.theme.colorScheme.error : theme.theme.textTheme.displayLarge?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
