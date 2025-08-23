import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../gen/easy_localization_generator.dart';
import 'list_move_bottom_sheet.dart';
import 'list_copy_bottom_sheet.dart';

class ListSelectionBottomSheet extends StatelessWidget {
  final int selectedCount;
  final List<String> selectedListIds;
  final VoidCallback onDelete;
  final VoidCallback onCopy;
  final VoidCallback onMove;

  const ListSelectionBottomSheet({
    super.key,
    required this.selectedCount,
    required this.selectedListIds,
    required this.onDelete,
    required this.onCopy,
    required this.onMove,
  });


  void _showCopyBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ListCopyBottomSheet(
        listIds: selectedListIds,
        onBack: (String destinationAreaId) async {
          if (kDebugMode) {
            print('📥 ListSelectionBottomSheet onBack called with: $destinationAreaId');
          }
          // First trigger the copy completion handler
          if (destinationAreaId.isNotEmpty) {
            if (kDebugMode) {
              print('✅ Calling onCopy()');
            }
            onCopy();
          } else {
            if (kDebugMode) {
              print('❌ destinationAreaId is empty, not calling onCopy');
            }
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: theme.theme.colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  LocaleKeys.selected.tr(),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: theme.theme.colorScheme.primary,
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: theme.theme.colorScheme.primary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(999.r),
                  ),
                  child: Text(
                    selectedCount.toString(),
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.theme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: onDelete,
                  child: Text(
                    LocaleKeys.delete.tr(),
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: theme.theme.colorScheme.error,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => _showCopyBottomSheet(context),
                  child: Text(
                    LocaleKeys.copyList.tr(),
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: theme.theme.textTheme.displayLarge?.color,
                    ),
                  ),
                ),
                /*Container(
                  width: 1,
                  height: 24.h,
                  color: theme.theme.dividerColor,
                ),
                TextButton(
                  onPressed: () => _showMoveBottomSheet(context),
                  child: Text(
                    'Taşı',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: theme.theme.textTheme.displayLarge?.color,
                    ),
                  ),
                ),*/
              ],
            ),
          ),
          SizedBox(height: MediaQuery.of(context).viewPadding.bottom),
        ],
      ),
    );
  }
}
