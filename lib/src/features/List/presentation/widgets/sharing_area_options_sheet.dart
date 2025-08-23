import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/GetWorkspacesWithListsBloc/get_workspaces_with_lists_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

class SharingAreaOptionsSheet extends StatelessWidget {
  final String areaName;
  final String areaId;
  final VoidCallback? onListSelect;
  final String listTitle;
  final String workspaceId;
  const SharingAreaOptionsSheet({
    super.key,
    required this.areaName,
    required this.areaId,
    this.onListSelect,
    required this.listTitle,
    required this.workspaceId,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Container(
      margin: EdgeInsets.only(bottom: MediaQuery.of(context).viewPadding.bottom),
      decoration: BoxDecoration(
        color: theme.theme.colorScheme.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: 24.r,
          right: 24.r,
          top: 12.r,
          bottom: 24.r,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                margin: EdgeInsets.only(bottom: 24.h),
                decoration: BoxDecoration(
                  color: theme.theme.dividerColor,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '"$areaName"',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: theme.theme.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, size: 24.r, color: theme.theme.textTheme.displayLarge?.color),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            Text(
              LocaleKeys.options.tr(),
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: theme.theme.textTheme.displayLarge?.color,
              ),
            ),
            SizedBox(height: 22.h),
            _buildOptionItem(
              context,
              icon: AssetSvg.selectedlist.svg(),
              title: LocaleKeys.selectLists.tr(),
              onTap: onListSelect,
              theme: theme,
            ),
            Divider(height: 32.h, color: theme.theme.dividerColor),
            _buildOptionItem(
              context,
              icon: AssetSvg.sharedperson.svg(),
              title: LocaleKeys.sharedPeople.tr(),
              onTap: () {
                context.push('/shared-contacts/$listTitle/$workspaceId');
              },
              theme: theme,
            ),
            Divider(height: 32.h, color: theme.theme.dividerColor),
            _buildOptionItem(
              context,
              icon: AssetSvg.deletedlist.svg(),
              title: LocaleKeys.deletedLists.tr(),
              onTap: () {
                context.push('/deleted-list/$workspaceId');
              },
              theme: theme,
            ),
            Divider(height: 32.h, color: theme.theme.dividerColor),
            _buildOptionItem(
              context,
              icon: AssetSvg.deleted.svg(),
              title: '"$areaName" ${LocaleKeys.shareAreadeleted.tr()}',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: Text(LocaleKeys.shareAreadeleted.tr()),
                    content: Text('"$areaName" paylaşım alanını silmek istediğinize emin misiniz?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: Text(LocaleKeys.giveUp.tr()),
                      ),
                      TextButton(
                        onPressed: () async {
                          final result = await context.read<ListRepository>().deleteWorkspace(areaId);
                          if (result?.hasException ?? false) {
                            customToastNotification(
                                // ignore: use_build_context_synchronously
                                context,
                                result?.exception?.graphqlErrors.first.message ?? LocaleKeys.somethingWentWrong.tr(),
                                ToastificationType.error);
                          } else {
                            customToastNotification(
                                // ignore: use_build_context_synchronously
                                context,
                                LocaleKeys.succesDeletedSharingArea.tr(),
                                ToastificationType.success);

                            // Refresh the workspaces data - this will automatically sync with SharingAreaBloc
                            // ignore: use_build_context_synchronously
                            context
                                .read<GetWorkspacesWithListsBloc>()
                                .add(GetWorkspacesWithListsEvent.getWorkspacesWithLists());

                            // ignore: use_build_context_synchronously
                            Navigator.pop(dialogContext);
                            // ignore: use_build_context_synchronously
                            Navigator.pop(context);
                          }
                        },
                        child: Text(
                          LocaleKeys.delete.tr(),
                          style: TextStyle(
                            color: theme.theme.colorScheme.error,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
              theme: theme,
              isDestructive: true,
            ),
            SizedBox(height: MediaQuery.of(context).viewPadding.bottom),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionItem(
    BuildContext context, {
    required SvgPicture icon,
    required String title,
    required VoidCallback? onTap,
    required AdaptiveThemeManager<ThemeData> theme,
    bool isDestructive = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          icon,
          SizedBox(width: 12.w),
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: isDestructive ? theme.theme.colorScheme.error : theme.theme.textTheme.displayLarge?.color,
            ),
          ),
        ],
      ),
    );
  }
}
