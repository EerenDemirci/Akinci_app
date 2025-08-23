import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/features/Auth/data/models/sign_up_model.dart';
import 'package:synclist/src/features/Auth/data/service/cf_turnstile_service.dart';
import 'package:synclist/src/features/Auth/data/service/service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';
import '../../../../config/svg/svgs.dart';
import '../../../../constant/custom_toast_notification.dart';
import '../../../../widgets/app_button.dart';
import '../../../../widgets/app_text_field.dart';
import '../../../../constant/app_dimensions.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    CfTurnstileService.updateToken();

    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _lastNameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleRegister() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });

      AuthService()
          .signUp(
              SignUpModel(
                firstName: _nameController.text,
                lastName: _lastNameController.text,
                email: _emailController.text,
                password: _passwordController.text,
              ),
              context)
          .then((value) {
        if (value?.exception != null) {
          // ignore: use_build_context_synchronously
          setState(() {
            _isLoading = false;
          });
          customToastNotification(
              // ignore: use_build_context_synchronously
              context,
              value?.exception!.graphqlErrors.first.message ?? '',
              ToastificationType.error);
        } else {
          setState(() {
            _isLoading = false;
          });
          // ignore: use_build_context_synchronously
          customToastNotification(
              // ignore: use_build_context_synchronously
              context,
              value?.parsedData?.mobileRegister.message ?? '',
              ToastificationType.success);
          // ignore: use_build_context_synchronously
          context.go('/verify-register', extra: _emailController.text);
        }
      });

      // Simulating API call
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
        centerTitle: false,
        title: GestureDetector(
          onTap: () {
            context.pop();
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(
                Icons.arrow_back_ios,
                size: 20.sp,
                color: theme.colorScheme.onSurface,
              ),
              Text(
                LocaleKeys.back.tr(),
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
        automaticallyImplyLeading: false,
        iconTheme: IconThemeData(
          color: theme.colorScheme.onSurface,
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
                // Title
                Text(
                  LocaleKeys.createAccount.tr(),
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingS),

                Text(
                  LocaleKeys.createListQuicklyShareEasily.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.grey400,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingXL),

                // First Name TextField
                AppTextField(
                  controller: _nameController,
                  label: LocaleKeys.name.tr(),
                  hint: LocaleKeys.nameDescription.tr(),
                  keyboardType: TextInputType.name,
                  borderColor: theme.colorScheme.primary,
                  prefix: const Icon(Icons.person_outline),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return LocaleKeys.pleaseFillAllFields.tr();
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppDimensions.spacingL),

                // Last Name TextField
                AppTextField(
                  controller: _lastNameController,
                  label: LocaleKeys.lastName.tr(),
                  hint: LocaleKeys.enterYourLastName.tr(),
                  keyboardType: TextInputType.name,
                  borderColor: theme.colorScheme.primary,
                  prefix: const Icon(Icons.person_outline),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return LocaleKeys.pleaseFillAllFields.tr();
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppDimensions.spacingL),

                // Email TextField
                AppTextField(
                  controller: _emailController,
                  label: LocaleKeys.email.tr(),
                  hint: LocaleKeys.enterYourEmail.tr(),
                  keyboardType: TextInputType.emailAddress,
                  borderColor: theme.colorScheme.primary,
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
                  borderColor: theme.colorScheme.primary,
                  controller: _passwordController,
                  label: LocaleKeys.password.tr(),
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
                const SizedBox(height: AppDimensions.spacingL),

                // Terms and Conditions Checkbox

                // Register Button
                AppButton(
                  borderRadius: BorderRadius.circular(999.r),
                  text: LocaleKeys.createAccount.tr(),
                  isLoading: _isLoading,
                  isFullWidth: true,
                  onPressed: _handleRegister,
                ),
                const SizedBox(height: AppDimensions.spacingXL),

                // Or divider
                Text(
                  LocaleKeys.or.tr(),
                  style: TextStyle(
                    color: AppColors.grey400,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingXL),

                // Social Register Buttons
                Row(
                  children: [
                    // Google Register Button
                    Expanded(
                      child: AppButton(
                        borderRadius: BorderRadius.circular(999.r),
                        backgroundColor: theme.colorScheme.surface,
                        textColor: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.w500,
                        text: 'Google',
                        type: AppButtonType.outline,
                        icon: AssetSvg.google,
                        onPressed: () {
                          // Handle Google registration
                        },
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacingM),

                    // Apple Register Button
                    Expanded(
                      child: AppButton(
                        borderRadius: BorderRadius.circular(999.r),
                        backgroundColor: theme.colorScheme.surface,
                        textColor: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.w500,
                        text: 'Apple',
                        type: AppButtonType.outline,
                        icon: AssetSvg.apple,
                        onPressed: () {
                          // Handle Apple registration
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.spacingXL),

                // Already have an account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      LocaleKeys.alreadyHaveAnAccount.tr(),
                      style: TextStyle(
                        color: AppColors.grey400,
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigate back to Login Page
                        context.go('/login');
                      },
                      child: Text(
                        LocaleKeys.signIn.tr(),
                        style: TextStyle(color: theme.primaryColor, fontWeight: FontWeight.w500, fontSize: 14.sp),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppDimensions.spacingXL),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
