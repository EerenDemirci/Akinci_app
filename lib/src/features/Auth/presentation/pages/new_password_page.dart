import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../widgets/app_button.dart';
import '../../../../widgets/app_text_field.dart';
import '../../../../constant/app_dimensions.dart';

class NewPasswordPage extends StatefulWidget {
  const NewPasswordPage({super.key});

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _createNewPassword() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });

      // Simulating API call to create new password
      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _isLoading = false;
        });

        // Navigate to success page or login
        context.go('/login');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: theme.colorScheme.onSurface,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.go('/login'),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          width: size.width,
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingXL),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: AppDimensions.spacingXXL),

                // Icon
                AssetSvg.letter.svg(
                  width: 54.r,
                  height: 54.r,
                ),
                const SizedBox(height: AppDimensions.spacingL),

                // Title
                Text(
                  LocaleKeys.newPasswordCreate.tr(),
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingM),

                // Description
                Text(
                  LocaleKeys.newPasswordCreateDesc.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.grey500,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingXXL),

                // New Password TextField
                AppTextField(
                  borderColor: theme.colorScheme.primary,
                  controller: _newPasswordController,
                  label: LocaleKeys.newPassword.tr(),
                  hint: LocaleKeys.createAPassword.tr(),
                  type: AppTextFieldType.password,
                  prefix: const Icon(Icons.lock_outline),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return LocaleKeys.pleaseEnterAPassword.tr();
                    }
                    if (value.length < 6) {
                      return LocaleKeys.passwordMustBeAtLeast6Characters.tr();
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppDimensions.spacingM),

                // Confirm Password TextField
                AppTextField(
                  borderColor: theme.colorScheme.primary,
                  controller: _confirmPasswordController,
                  label: LocaleKeys.confirmPassword.tr(),
                  hint: LocaleKeys.createAPassword.tr(),
                  type: AppTextFieldType.password,
                  prefix: const Icon(Icons.lock_outline),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return LocaleKeys.pleaseEnterYourPasswordAgain.tr();
                    }
                    if (value != _newPasswordController.text) {
                      return LocaleKeys.passwordNotMatch.tr();
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppDimensions.spacingL),

                // Create Password Button
                AppButton(
                  borderRadius: BorderRadius.circular(999.r),
                  text: LocaleKeys.createPassword.tr(),
                  isLoading: _isLoading,
                  isFullWidth: true,
                  onPressed: _createNewPassword,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
