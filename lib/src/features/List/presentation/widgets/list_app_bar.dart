import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/features/List/presentation/widgets/avatar_stack.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../../gen/easy_localization_generator.dart';
import '../Blocs/listBloc/sharing_area_bloc.dart';
import 'sharing_areas_dialog.dart';
import 'sharing_area_options_sheet.dart';

class ListAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isSelectionMode;
  final Function(bool) onSelectionModeChanged;

  const ListAppBar({
    super.key,
    this.isSelectionMode = false,
    required this.onSelectionModeChanged,
  });

  void _showOptions(BuildContext context, String areaName, String areaId) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => SharingAreaOptionsSheet(
        areaName: areaName,
        areaId: areaId,
        onListSelect: () {
          Navigator.pop(context);
          onSelectionModeChanged(true);
        },
        listTitle: areaName,
        workspaceId: areaId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return BlocBuilder<SharingAreaBloc, SharingAreaState>(
      builder: (context, state) {
        return AppBar(
          backgroundColor: state.areas.isEmpty ? theme.theme.scaffoldBackgroundColor : null,
          elevation: state.areas.isEmpty ? 0 : null,
          leadingWidth: MediaQuery.of(context).size.width / 1.5,
          leading: BlocBuilder<SharingAreaBloc, SharingAreaState>(
            builder: (context, state) {
              if (state.areas.isEmpty) {
                return const SizedBox.shrink();
              }

              return Padding(
                padding: EdgeInsets.only(left: 16.w),
                child: GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.transparent,
                      isScrollControlled: true,
                      enableDrag: true,
                      showDragHandle: false,
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.95,
                      ),
                      builder: (context) => Wrap(
                        children: [
                          const SharingAreasBottomSheet(),
                        ],
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        ((state.selectedArea?.name.length ?? 0) > 15)
                            ? '${state.selectedArea!.name.substring(0, 15)}...'
                            : (state.selectedArea?.name ?? ''),
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w600,
                          color: theme.theme.textTheme.displayLarge?.color,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: theme.theme.textTheme.displayLarge?.color,
                        size: 30.r,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          actions: [
            if (isSelectionMode)
              Padding(
                padding: EdgeInsets.only(right: 16.w),
                child: TextButton(
                  onPressed: () => onSelectionModeChanged(false),
                  child: Text(
                    LocaleKeys.giveUp.tr(),
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: theme.theme.colorScheme.primary,
                    ),
                  ),
                ),
              )
            else
              BlocBuilder<SharingAreaBloc, SharingAreaState>(
                builder: (context, state) {
                  if (state.areas.isEmpty) {
                    return const SizedBox.shrink();
                  }

                  return Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          context.push('/shared-contacts/${state.selectedArea?.name}/${state.selectedArea?.id}');
                        },
                        child: AvatarStack(
                          avatarUrls: state.selectedArea?.users
                                  .map((e) => '${Config.fileUrl}${e.user.avatar ?? ''}')
                                  .toList() ??
                              [],
                          names: state.selectedArea?.users.map((e) => e.user.firstname ?? '').toList() ?? [],
                          backgroundColor: theme.theme.colorScheme.primary,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      IconButton(
                        onPressed: state.selectedArea != null
                            ? () => _showOptions(context, state.selectedArea!.name, state.selectedArea!.id)
                            : null,
                        icon: Icon(
                          Icons.more_horiz_outlined,
                          color: theme.theme.textTheme.displayLarge?.color,
                          size: 30.r,
                        ),
                      ),
                      SizedBox(width: 10.w),
                    ],
                  );
                },
              ),
          ],
        );
      },
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(56.h);
}
