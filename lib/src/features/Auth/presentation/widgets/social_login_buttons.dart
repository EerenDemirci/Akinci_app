import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:synclist/src/features/Auth/data/service/service.dart';
import '../../../../widgets/app_button.dart';
import '../../../../constant/app_dimensions.dart';

class SocialLoginButtons extends StatelessWidget {
  final VoidCallback? onGooglePressed;
  final VoidCallback? onApplePressed;

  const SocialLoginButtons({
    super.key,
    this.onGooglePressed,
    this.onApplePressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Column(
      children: [
        // Or divider
        Text(
          LocaleKeys.orConnectWithYourAccount.tr(),
          style: TextStyle(
            color: AppColors.grey400,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: AppDimensions.spacingXL),

        // Social Login Buttons
        Row(
          children: [
            // Google Login Button
            Expanded(
              child: AppButton(
                backgroundColor: theme.theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(999.r),
                text: 'Google',
                type: AppButtonType.outline,
                icon: AssetSvg.google,
                textColor: theme.theme.colorScheme.onSurface,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                onPressed: onGooglePressed ??
                    () {
                      // Handle Google login
                      AuthService().loginWithGoogle(context);
                    },
              ),
            ),
            const SizedBox(width: AppDimensions.spacingM),

            // Apple Login Button
            Expanded(
              child: AppButton(
                textColor: theme.theme.colorScheme.onSurface,
                backgroundColor: theme.theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(999.r),
                text: 'Apple',
                type: AppButtonType.outline,
                icon: AssetSvg.apple,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                onPressed: onApplePressed ??
                    () {
                      // Handle Apple login
                    },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
