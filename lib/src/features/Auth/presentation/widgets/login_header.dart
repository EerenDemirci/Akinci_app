import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../constant/app_dimensions.dart';
import '../../../../config/theme/colors.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Column(
      children: [
        // App Logo or Title
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60.r,
              height: 60.r,
              decoration: BoxDecoration(
                color: theme.theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(18.r),
                image: DecorationImage(
                  image: AssetImage('assets/logo/playstore.png'),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.25),
                    blurRadius: 18,
                    spreadRadius: 0,
                    offset: const Offset(0, 8),
                  ),
                  BoxShadow(
                    color: AppColors.primaryLight2.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppDimensions.spacingS),
            Text(
              'Easytrade',
              style: TextStyle(
                fontSize: 25.sp,
                fontWeight: FontWeight.w500,
                color: theme.theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingXXXL),
      ],
    );
  }
}
