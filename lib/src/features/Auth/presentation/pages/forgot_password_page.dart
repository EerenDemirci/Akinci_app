import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/features/Auth/data/service/cf_turnstile_service.dart';
import 'package:synclist/src/features/Auth/data/service/service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';
import '../../../../constant/custom_toast_notification.dart';
import '../../../../widgets/app_button.dart';
import '../../../../widgets/app_text_field.dart';
import '../../../../constant/app_dimensions.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  @override
  void initState() {
    CfTurnstileService.updateToken();
    super.initState();
  }

  void _sendVerificationCode() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });

      AuthService().sendOtpForResetPassword(_emailController.text).then((value) {
        if (value?.exception != null) {
          // ignore: use_build_context_synchronously
          setState(() {
            _isLoading = false;
          });
          // ignore: use_build_context_synchronously
          customToastNotification(
              context, value?.exception!.graphqlErrors.first.message ?? '', ToastificationType.error);
        } else {
          // ignore: use_build_context_synchronously
          setState(() {
            _isLoading = false;
          });
          // ignore: use_build_context_synchronously
          customToastNotification(
              // ignore: use_build_context_synchronously
              context,
              value?.parsedData?.mobileSendOtpForResetPassword.message ?? '',
              ToastificationType.success);
          // ignore: use_build_context_synchronously
          context.go('/verify-forgot-password', extra: _emailController.text);
        }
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
                AssetSvg.fish.svg(
                  width: 54.r,
                  height: 54.r,
                ),
                const SizedBox(height: AppDimensions.spacingL),

                // Title
                Text(
                  LocaleKeys.forgotPassword.tr(),
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingM),

                // Description
                Text(
                  LocaleKeys.enterYourEmailAndWeWillSendYouAVerificationCodeToResetYourPassword.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.grey500,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingXXL),

                // Email TextField
                AppTextField(
                  borderColor: theme.colorScheme.primary,
                  controller: _emailController,
                  label: LocaleKeys.email.tr(),
                  hint: LocaleKeys.enterYourEmail.tr(),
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

                // Send Code Button
                AppButton(
                  borderRadius: BorderRadius.circular(999.r),
                  text: LocaleKeys.sendVerificationCode.tr(),
                  isLoading: _isLoading,
                  isFullWidth: true,
                  onPressed: _sendVerificationCode,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
