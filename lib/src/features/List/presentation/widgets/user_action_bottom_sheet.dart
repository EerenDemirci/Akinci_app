import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:synclist/src/features/List/presentation/widgets/role_selection_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserActionBottomSheet extends StatelessWidget {
  final String userName;

  const UserActionBottomSheet({
    super.key,
    required this.userName,
  });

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
                    userName,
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
                    size: 24.r,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
            leading: AssetSvg.role.svg(),
            title: Text(
              LocaleKeys.roleEdit.tr(),
              style: TextStyle(
                  fontSize: 14.sp, color: theme.theme.textTheme.displayLarge?.color, fontWeight: FontWeight.w600),
            ),
            onTap: () {
              Navigator.pop(context);
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (context) => RoleSelectionBottomSheet(
                  userName: userName,
                ),
              );
            },
          ),
          Divider(height: 2.h, color: theme.theme.dividerColor),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
            leading: AssetSvg.listhistory.svg(),
            title: Text(
              LocaleKeys.history.tr(),
              style: TextStyle(
                  fontSize: 14.sp, color: theme.theme.textTheme.displayLarge?.color, fontWeight: FontWeight.w600),
            ),
            onTap: () {
              // Handle history view
              Navigator.pop(context);
            },
          ),
          Divider(height: 2.h, color: theme.theme.dividerColor),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
            leading: AssetSvg.deleteperson.svg(),
            title: Text(
              '"Evim" Paylaşım Alanından Çıkar',
              style: TextStyle(
                fontSize: 14.sp,
                color: theme.theme.colorScheme.error,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: () {
              // Handle remove from sharing
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
