import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';
import '../../../../../gen/easy_localization_generator.dart';
import '../Blocs/listBloc/sharing_area_bloc.dart';
import 'avatar_stack.dart';
import '../../domain/repositories/list_repository.dart';
import '../../../../constant/custom_toast_notification.dart';

class ListCopyBottomSheet extends StatelessWidget {
  final String? listId;
  final List<String>? listIds;
  final Function(String destinationAreaId) onBack;

  const ListCopyBottomSheet({
    super.key,
    this.listId,
    this.listIds,
    required this.onBack,
  }) : assert(listId != null || listIds != null, 'Either listId or listIds must be provided');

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
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    // We don't have a specific area ID for back button, so use empty string
                    onBack('');
                  },
                  child: Row(
                    children: [
                      Icon(Icons.arrow_back_ios, size: 20.r, color: theme.theme.textTheme.displayLarge?.color),
                      SizedBox(width: 8.w),
                      Text(
                        LocaleKeys.copyList.tr(),
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: theme.theme.textTheme.displayLarge?.color,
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
            SizedBox(height: 24.h),
            BlocBuilder<SharingAreaBloc, SharingAreaState>(
              builder: (context, state) {
                return Column(
                  children: [
                    for (final area in state.areas) ...[
                      InkWell(
                        onTap: () async {
                          final currentWorkspaceId = context.read<SharingAreaBloc>().state.selectedAreaId;
                          if (kDebugMode) {
                            print('🔄 Copy operation started');
                          }
                          if (kDebugMode) {
                            print('📍 Current workspace: $currentWorkspaceId');
                            print('🎯 Target workspace: ${area.id}');
                            print('📋 List ID: $listId');
                            print('📋 List IDs: $listIds');
                          }

                          if (currentWorkspaceId == null) {
                            if (kDebugMode) {
                              print('❌ Current workspace is null');
                            }
                            return;
                          }

                          bool success = false;

                          // Perform the copy operation using API
                          if (listId != null) {
                            if (kDebugMode) {
                              print('🔄 Copying single list...');
                            }
                            final result = await ListRepository().copyList(
                              area.id, // destinationWorkspaceId
                              currentWorkspaceId, // workspaceId
                              listId!, // listId
                            );
                            success = result?.hasException == false;
                            if (kDebugMode) {
                              print('✅ Single copy result: $success');
                            }
                            if (result?.hasException == true) {
                              if (kDebugMode) {
                                print('❌ API Error: ${result?.exception}');
                              }
                            }
                          } else if (listIds != null) {
                            if (kDebugMode) {
                              print('🔄 Copying multiple lists using bulk API...');
                            }
                            final result = await ListRepository().copyListMulti(
                              area.id, // destinationWorkspaceId
                              currentWorkspaceId, // workspaceId
                              listIds!, // listIds
                            );
                            success = result?.hasException == false;
                            if (kDebugMode) {
                              print('✅ Bulk copy result: $success');
                            }
                            if (result?.hasException == true) {
                              if (kDebugMode) {
                                print('❌ Bulk copy API Error: ${result?.exception}');
                              }
                            }
                          }

                          if (kDebugMode) {
                            print('🏁 Final success status: $success');
                          }

                          // Try to close this bottom sheet
                          if (context.mounted) {
                            await Navigator.maybePop(context);
                          }

                          // Execute the callback with destination area ID
                          if (success) {
                            if (kDebugMode) {
                              print('✅ Calling onBack with area.id: ${area.id}');
                            }
                            onBack(area.id);
                          } else {
                            // Show error message
                            if (context.mounted) {
                              customToastNotification(
                                  context, LocaleKeys.copyListError.tr(), ToastificationType.error);
                            }
                            // Still call back with empty string to indicate failure
                            if (kDebugMode) {
                              print('❌ Calling onBack with empty string');
                            }
                            onBack('');
                          }
                        },
                        child: _buildSharingArea(
                          area.name,
                          area.users.map((e) => e.user.avatar ?? '').toList(),
                          AdaptiveTheme.of(context),
                        ),
                      ),
                      if (area != state.areas.last)
                        Divider(height: 32.h, color: AdaptiveTheme.of(context).theme.dividerColor),
                    ],
                  ],
                );
              },
            ),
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
}
