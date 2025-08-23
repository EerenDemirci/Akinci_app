import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'avatar_stack.dart';

class ListHeader extends StatelessWidget {
  final String title;
  final String date;
  final List<String> avatarUrls;
  final VoidCallback? onMoreTap;
  final Widget? trailing;

  const ListHeader({
    super.key,
    required this.title,
    required this.date,
    required this.avatarUrls,
    this.onMoreTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            AvatarStack(
              avatarUrls: avatarUrls,
              backgroundColor: theme.theme.colorScheme.surface,
            ),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: theme.theme.textTheme.displayLarge?.color,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Container(
                      height: 10.r,
                      width: 10.r,
                      decoration: BoxDecoration(
                        color: theme.theme.colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                    )
                  ],
                ),
                Text(
                  date,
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
        if (trailing != null)
          trailing!
        else if (onMoreTap != null)
          InkWell(
            onTap: onMoreTap,
            child: Icon(
              Icons.more_horiz_outlined,
              color: theme.theme.textTheme.displayLarge?.color,
              size: 30.r,
            ),
          )
      ],
    );
  }
}
