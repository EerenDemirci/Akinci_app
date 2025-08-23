import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../widgets/app_text_field.dart';
import '../../../../constant/app_dimensions.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final GlobalKey<FormState> formKey;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Form(
      key: formKey,
      child: Column(
        children: [
          // Email TextField
          AppTextField(
            controller: emailController,
            label: LocaleKeys.email.tr(),
            hint: LocaleKeys.enterYourEmail.tr(),
            borderColor: theme.theme.colorScheme.primary,
            keyboardType: TextInputType.emailAddress,
            prefix: const Icon(Icons.email_outlined),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return LocaleKeys.pleaseEnterYourEmail.tr();
              }
              if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                return LocaleKeys.pleaseEnterValidEmail.tr();
              }
              return null;
            },
          ),
          const SizedBox(height: AppDimensions.spacingL),

          // Password TextField
          AppTextField(
            controller: passwordController,
            borderColor: theme.theme.colorScheme.primary,
            label: LocaleKeys.password.tr(),
            hint: LocaleKeys.enterYourPassword.tr(),
            type: AppTextFieldType.password,
            prefix: const Icon(Icons.lock_outline),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return LocaleKeys.pleaseEnterYourPassword.tr();
              }
              if (value.length < 6) {
                return LocaleKeys.passwordMustBeAtLeast6Characters.tr();
              }
              return null;
            },
          ),
          const SizedBox(height: AppDimensions.spacingXS),

          // Forgot Password
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AssetSvg.fish.svg(),
                const SizedBox(width: AppDimensions.spacingS),
                TextButton(
                  onPressed: () {
                    // Handle forgot password
                    context.go('/forgot-password');
                  },
                  child: Text(
                    LocaleKeys.forgotPassword.tr(),
                    style: TextStyle(
                      color: theme.theme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
