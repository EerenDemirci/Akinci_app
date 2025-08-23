import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:synclist/gen/easy_localization_generator.dart';

class ListProgress extends StatelessWidget {
  final int completed;
  final int total;
  final double percentage;

  const ListProgress({
    super.key,
    required this.completed,
    required this.total,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "$completed/$total ${LocaleKeys.complated.tr()}",
              style: TextStyle(
                fontSize: 14.sp,
                color: theme.theme.textTheme.bodyMedium?.color,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              "%${(percentage).toInt()}",
              style: TextStyle(
                fontSize: 14.sp,
                color: theme.theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: LinearProgressIndicator(
            value: percentage / 100,
            // ignore: deprecated_member_use
            backgroundColor: theme.theme.colorScheme.primary.withOpacity(0.2),
            valueColor: AlwaysStoppedAnimation<Color>(
              theme.theme.colorScheme.primary,
            ),
            minHeight: 8.h,
          ),
        ),
      ],
    );
  }
}
