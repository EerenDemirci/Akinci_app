import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import '../Blocs/listBloc/sharing_area_bloc.dart';
import 'avatar_stack.dart';

class ListMoveBottomSheet extends StatelessWidget {
  final String? listId;
  final List<String>? listIds;
  final VoidCallback onBack;

  const ListMoveBottomSheet({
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
                    onBack();
                  },
                  child: Row(
                    children: [
                      Icon(Icons.arrow_back_ios, size: 20.r, color: theme.theme.textTheme.displayLarge?.color),
                      SizedBox(width: 8.w),
                      Text(
                        LocaleKeys.moveList.tr(),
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
                      if (area.id != state.selectedAreaId) ...[
                        InkWell(
                          onTap: () async {
                            // First perform the move operation
                            if (listId != null) {
                              context.read<SharingAreaBloc>().add(
                                    MoveListToArea(
                                      listId: listId!,
                                      targetAreaId: area.id,
                                    ),
                                  );
                            } else if (listIds != null) {
                              context.read<SharingAreaBloc>().add(
                                    MoveMultipleListsToArea(
                                      listIds: listIds!,
                                      targetAreaId: area.id,
                                    ),
                                  );
                            }

                            // Wait a bit for the state to update
                            await Future.delayed(const Duration(milliseconds: 100));

                            // Try to close this bottom sheet
                            if (context.mounted) {
                              await Navigator.maybePop(context);
                            }

                            // Execute the callback
                            onBack();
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
