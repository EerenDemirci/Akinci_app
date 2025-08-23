import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/GetWorkspacesWithListsBloc/get_workspaces_with_lists_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';
import '../Blocs/listBloc/sharing_area_bloc.dart';
import 'avatar_stack.dart';

class SharingAreasBottomSheet extends StatelessWidget {
  const SharingAreasBottomSheet({super.key});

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
                Text(
                  LocaleKeys.sharingAreas.tr(),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: theme.theme.textTheme.displayLarge?.color,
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
            SizedBox(height: 24.h),
            BlocBuilder<GetWorkspacesWithListsBloc, GetWorkspacesWithListsState>(
              builder: (context, state) {
                return state.maybeWhen(
                    orElse: () => const SizedBox.shrink(),
                    success: (workspacesWithLists) {
                      if (workspacesWithLists.isEmpty) {
                        return Column(
                          children: [
                            SizedBox(height: 24.h),
                            Text(
                              LocaleKeys.dontSharing.tr(),
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: theme.theme.textTheme.bodyLarge?.color,
                              ),
                            ),
                            SizedBox(height: 24.h),
                            _buildAddButton(theme, context),
                          ],
                        );
                      }

                      return Column(
                        children: [
                          for (final area in workspacesWithLists) ...[
                            InkWell(
                              onTap: () {
                                context.read<SharingAreaBloc>().add(SelectSharingArea(area.id ?? ''));
                                Navigator.pop(context);
                              },
                              child: _buildSharingArea(
                                area.name,
                                area.users
                                    .where((e) => e.user.avatar != null)
                                    .map((e) => Config.fileUrl + e.user.avatar!)
                                    .toList(),
                                theme,
                              ),
                            ),
                            if (area != workspacesWithLists.last)
                              Divider(height: 32.h, color: theme.theme.dividerColor),
                          ],
                          Divider(height: 32.h, color: theme.theme.dividerColor),
                          _buildAddButton(theme, context),
                        ],
                      );
                    });
              },
            ),
            SizedBox(height: MediaQuery.of(context).viewPadding.bottom),
          ],
        ),
      ),
    );
  }

  Widget _buildSharingArea(String title, List<String> avatarUrls, AdaptiveThemeManager<ThemeData> theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.theme.textTheme.displayLarge?.color,
          ),
        ),
        AvatarStack(
          avatarUrls: avatarUrls,
          backgroundColor: theme.theme.colorScheme.surface,
        ),
      ],
    );
  }

  Widget _buildAddButton(AdaptiveThemeManager<ThemeData> theme, BuildContext context) {
    return InkWell(
      onTap: () {
        // Show dialog to enter area name
        final controller = TextEditingController();
        showDialog(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text(LocaleKeys.shareAreaAdd.tr()),
            content: TextField(
              controller: controller,
              autofocus: true,
              decoration: InputDecoration(
                hintText: LocaleKeys.shareAreaName.tr(),
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) async {
                if (value.isNotEmpty) {
                  // Önce dialog'u kapatalım
                  Navigator.pop(dialogContext);
                  // Sonra bottom sheet'i kapatalım
                  if (context.mounted) {
                    Navigator.pop(context);
                  }
                  // En son ekleme işlemini yapalım
                  context.read<SharingAreaBloc>().add(AddSharingArea(value));
                }
              },
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(LocaleKeys.cancel.tr()),
              ),
              TextButton(
                onPressed: () async {
                  if (controller.text.isNotEmpty) {
                    final result = await ListRepository().createWorkspace(controller.text);
                    if (result?.hasException ?? false) {
                      customToastNotification(
                          // ignore: use_build_context_synchronously
                          context,
                          result?.exception?.graphqlErrors.first.message ?? LocaleKeys.error.tr(),
                          ToastificationType.error);
                    } else {
                      // ignore: use_build_context_synchronously
                      customToastNotification(context, LocaleKeys.shareAreaAdded.tr(), ToastificationType.success);
                      // ignore: use_build_context_synchronously
                      context
                          .read<GetWorkspacesWithListsBloc>()
                          .add(GetWorkspacesWithListsEvent.getWorkspacesWithLists());
                      // ignore: use_build_context_synchronously
                      Navigator.pop(dialogContext);
                    }
                    // Önce dialog'u kapatalım

                    // En son ekleme işlemini yapalım
                    // ignore: use_build_context_synchronously
                    context.read<SharingAreaBloc>().add(AddSharingArea(controller.text));
                  }
                },
                child: Text(LocaleKeys.add.tr()),
              ),
            ],
          ),
        );
      },
      child: Row(
        children: [
          Container(
            width: 40.r,
            height: 40.r,
            decoration: BoxDecoration(
              color: theme.theme.primaryColor.withOpacity(0.3),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.add,
              color: theme.theme.primaryColor,
              size: 30.r,
              weight: 100,
            ),
          ),
          SizedBox(width: 12.w),
          Text(
            LocaleKeys.shareAreaAdd.tr(),
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: theme.theme.textTheme.displayLarge?.color,
            ),
          ),
        ],
      ),
    );
  }
}
