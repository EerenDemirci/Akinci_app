import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:synclist/gen/easy_localization_generator.dart';

class RoleSelectionBottomSheet extends StatefulWidget {
  final String userName;

  const RoleSelectionBottomSheet({
    super.key,
    required this.userName,
  });

  @override
  State<RoleSelectionBottomSheet> createState() => _RoleSelectionBottomSheetState();
}

class _RoleSelectionBottomSheetState extends State<RoleSelectionBottomSheet> {
  String selectedRole = LocaleKeys.editor.tr(); // Default selected role

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom + 16.h),
      decoration: BoxDecoration(
        color: theme.theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  child: Icon(Icons.person, size: 24.r),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    '"${widget.userName}" ${LocaleKeys.person.tr()}',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.theme.textTheme.displayLarge?.color,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    LocaleKeys.okey.tr(),
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: theme.theme.colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              setState(() {
                selectedRole = LocaleKeys.editor.tr();
              });
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          LocaleKeys.editor.tr(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: theme.theme.textTheme.displayLarge?.color,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          LocaleKeys.editorHint.tr(),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: theme.theme.textTheme.bodyMedium?.color,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (selectedRole == LocaleKeys.editor.tr())
                    Icon(
                      Icons.check,
                      color: Colors.green,
                      size: 24.r,
                    ),
                ],
              ),
            ),
          ),
          Divider(height: 10.h, color: theme.theme.dividerColor),
          InkWell(
            onTap: () {
              setState(() {
                selectedRole = LocaleKeys.viewer.tr();
              });
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          LocaleKeys.viewer.tr(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: theme.theme.textTheme.displayLarge?.color,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          LocaleKeys.viewerHint.tr(),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: theme.theme.textTheme.bodyMedium?.color,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (selectedRole == LocaleKeys.viewer.tr())
                    Icon(
                      Icons.check,
                      color: Colors.green,
                      size: 24.r,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
