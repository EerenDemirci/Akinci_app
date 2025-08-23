import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/GetWorkspacesWithListsBloc/get_workspaces_with_lists_bloc.dart';
import 'package:synclist/src/features/List/presentation/Blocs/bloc/get_deleted_lists_bloc.dart';

import 'package:toastification/toastification.dart';

class DeletedListBottomSheet extends StatelessWidget {
  const DeletedListBottomSheet({super.key, required this.listId, required this.workspaceId});
  final String listId;
  final String workspaceId;

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Container(
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 24.h,
        bottom: 40.h,
      ),
      decoration: BoxDecoration(
        color: theme.theme.bottomSheetTheme.backgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 8.w),
                child: Text(
                  '"Alışveriş Listem" ${LocaleKeys.options.tr()}',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: theme.theme.textTheme.displayLarge?.color,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(
                  Icons.close,
                  color: theme.theme.textTheme.displayLarge?.color,
                  size: 24.r,
                ),
              ),
            ],
          ),
          ListTile(
            leading: AssetSvg.back.svg(),
            title: Text(
              LocaleKeys.restore.tr(),
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: theme.theme.colorScheme.primary,
              ),
            ),
            onTap: () {
              ListRepository().restoreList(listId, workspaceId).then((value) {
                if (value?.hasException ?? false) {
                  customToastNotification(
                      // ignore: use_build_context_synchronously
                      context,
                      value?.exception?.toString() ?? LocaleKeys.listRestoreError.tr(),
                      ToastificationType.error);
                } else {
                  // ignore: use_build_context_synchronously
                  customToastNotification(context, value?.parsedData?.mRestoreList.message ?? LocaleKeys.listRestoredSuccessfully.tr(),
                      ToastificationType.success);

                  // ignore: use_build_context_synchronously
                  context.read<GetDeletedListsBloc>().add(GetDeletedListsEvent.getDeletedLists(workspaceId));
                  // ignore: use_build_context_synchronously
                  context
                      .read<GetWorkspacesWithListsBloc>()
                      .add(const GetWorkspacesWithListsEvent.getWorkspacesWithLists());
                  // ignore: use_build_context_synchronously
                  context.pop();
                }
              });
              Navigator.pop(context);
            },
          ),
          Divider(height: 16.h, color: theme.theme.dividerColor),
          ListTile(
            leading: AssetSvg.deleted.svg(),
            title: Text(
              LocaleKeys.permanentDelete.tr(),
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: theme.theme.colorScheme.error,
              ),
            ),
            onTap: () {
              // TODO: Implement permanent delete functionality
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
