import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SharedContactItem extends StatelessWidget {
  final String name;
  final String? role;
  final String? imageUrl;
  final bool isPending;
  final VoidCallback? onAccept;
  final VoidCallback? onReject;
  final VoidCallback? onMoreTap;
  final bool isCreator;
  const SharedContactItem({
    super.key,
    required this.name,
    this.role,
    this.imageUrl,
    this.isPending = false,
    this.onAccept,
    this.onReject,
    this.onMoreTap,
    this.isCreator = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: theme.theme.colorScheme.secondary,
        border: Border.all(
          color: role == null ? theme.theme.colorScheme.primary : Colors.transparent,
          width: 1.w,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20.r,
            backgroundImage: imageUrl != null ? NetworkImage(imageUrl!) : null,
            child: imageUrl == null ? Icon(Icons.person, size: 24.r, color: Colors.white) : null,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isCreator ? '$name (${LocaleKeys.me.tr()})' : name,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: theme.theme.textTheme.displayLarge?.color,
                  ),
                ),
                if (role != null || isPending)
                  Row(
                    children: [
                      if (isPending)
                        AssetSvg.hand.svg(
                          width: 12.r,
                          height: 12.r,
                        ),
                      if (isPending) SizedBox(width: 4.w),
                      Text(
                        isPending ? LocaleKeys.wantToJoin.tr() : role!,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: isPending ? theme.theme.colorScheme.primary : theme.theme.textTheme.bodyMedium?.color,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          if (isPending) ...[
            IconButton(
              onPressed: onAccept,
              icon: Container(
                width: 40.r,
                height: 40.r,
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check,
                  color: Colors.green,
                  size: 20.r,
                ),
              ),
            ),
            IconButton(
              onPressed: onReject,
              icon: Container(
                width: 40.r,
                height: 40.r,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFEBEE),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.close,
                  color: Colors.red,
                  size: 20.r,
                ),
              ),
            ),
          ] else
            IconButton(
              onPressed: onMoreTap,
              icon: Icon(
                Icons.more_horiz,
                size: 24.r,
                color: Colors.grey,
              ),
            ),
        ],
      ),
    );
  }
}
