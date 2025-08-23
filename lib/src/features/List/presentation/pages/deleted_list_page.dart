import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/core/functions/datetime_format_date.dart';
import 'package:synclist/src/features/List/presentation/Blocs/bloc/get_deleted_lists_bloc.dart';
import 'package:synclist/src/features/List/presentation/widgets/avatar_stack.dart';
import 'package:synclist/src/features/List/presentation/widgets/deleted_list_bottom_sheet.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeletedListPage extends StatelessWidget {
  final String workspaceId;
  const DeletedListPage({super.key, required this.workspaceId});

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leadingWidth: 30.w,
        title: Text(
          LocaleKeys.deletedLists.tr(),
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: theme.theme.textTheme.displayLarge?.color,
          ),
        ),
      ),
      body: BlocBuilder<GetDeletedListsBloc, GetDeletedListsState>(
        bloc: context.read<GetDeletedListsBloc>()..add(GetDeletedListsEvent.getDeletedLists(workspaceId)),
        builder: (context, state) {
          return state.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (deletedLists) => ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              itemCount: deletedLists?.length ?? 0,
              itemBuilder: (context, index) {
                final deletedList = deletedLists?[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 16.h),
                  decoration: BoxDecoration(
                    color: theme.theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                                child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    AvatarStack(
                                      isFilter: true,
                                      avatarUrls: deletedLists![index].guest_users!.map((e) => e.avatar ?? '').toList(),
                                      backgroundColor: theme.theme.colorScheme.surface,
                                    ),
                                    SizedBox(width: 10.w),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              deletedList?.name ?? '',
                                              style: TextStyle(
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.w600,
                                                color: theme.theme.textTheme.displayLarge?.color,
                                              ),
                                            ),
                                            SizedBox(width: 10.w),
                                          ],
                                        ),
                                        Text(
                                          '${formatDateDatetime(deletedList?.deleted_at ?? DateTime.now())} tarihinde silindi.',
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            color: theme.theme.textTheme.bodyMedium?.color,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                InkWell(
                                  onTap: () {
                                    showModalBottomSheet(
                                      context: context,
                                      backgroundColor: Colors.transparent,
                                      builder: (context) => DeletedListBottomSheet(
                                          listId: deletedList?.id ?? '', workspaceId: workspaceId),
                                    );
                                  },
                                  child: Icon(
                                    Icons.more_horiz_outlined,
                                    color: theme.theme.textTheme.displayLarge?.color,
                                    size: 30.r,
                                  ),
                                )
                              ],
                            )),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "${deletedList?.itemsBought.toInt()}/${deletedList?.itemCount.toInt()} ${LocaleKeys.complated.tr()}",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: theme.theme.textTheme.bodyMedium?.color,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  "${deletedList?.progress.toStringAsFixed(2)}%",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: theme.theme.textTheme.bodyMedium?.color,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10.r),
                              child: LinearProgressIndicator(
                                value: deletedList?.progress ?? 0,
                                backgroundColor: AppColors.grey50,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  theme.theme.appBarTheme.surfaceTintColor ?? Colors.black,
                                ),
                                minHeight: 10.h,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
            error: (message) => Center(child: Text(message)),
          );
        },
      ),
    );
  }
}
