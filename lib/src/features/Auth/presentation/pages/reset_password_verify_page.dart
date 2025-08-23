import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:toastification/toastification.dart';
import '../../../../widgets/app_button.dart';
import '../../../../constant/app_dimensions.dart';

class ResetPasswordVerifyPage extends StatefulWidget {
  final Map<String, dynamic>? extraData;

  const ResetPasswordVerifyPage({super.key, this.extraData});

  @override
  State<ResetPasswordVerifyPage> createState() => _ResetPasswordVerifyPageState();
}

class _ResetPasswordVerifyPageState extends State<ResetPasswordVerifyPage> {
  final List<TextEditingController> _codeControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(
    6,
    (index) => FocusNode(),
  );

  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String _email = "user@example.com";

  @override
  void initState() {
    super.initState();
    if (widget.extraData != null && widget.extraData!.containsKey('email')) {
      _email = widget.extraData!['email'] as String;
    }
  }

  @override
  void dispose() {
    for (var controller in _codeControllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _verifyCodeAndResetPassword() {
    if (_formKey.currentState?.validate() ?? false) {
      // Combine all digits
      String code = _codeControllers.map((controller) => controller.text).join();

      if (code.length != 6) {
        customToastNotification(context, 'Lütfen 6 haneli doğrulama kodunu giriniz', ToastificationType.error);
        return;
      }

      setState(() {
        _isLoading = true;
      });

      // Simulating API call to verify code and reset password
      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _isLoading = false;
        });

        // Show success message and navigate to login
        customToastNotification(context, 'Şifre başarıyla sıfırlandı', ToastificationType.success);

        Future.delayed(const Duration(seconds: 1), () {
          context.go('/new-password');
        });
      });
    }
  }

  void _resendCode() {
    customToastNotification(context, 'Doğrulama kodu tekrar gönderildi', ToastificationType.success);
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: theme.theme.colorScheme.onSurface,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.go('/forgot-password'),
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
                const SizedBox(height: AppDimensions.spacingL),
                AssetSvg.letter.svg(
                  height: 54.r,
                  width: 54.r,
                ),

                // Title
                Text(
                  LocaleKeys.verifyCode.tr(),
                  style: TextStyle(
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w600,
                    color: theme.theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingM),

                // Description
                _buildDescriptionText(theme.theme),

                const SizedBox(height: AppDimensions.spacingXXXXL),

                // Verification Code Boxes
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(
                    6,
                    (index) => _buildCodeDigitBox(index, theme.theme),
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingXL),

                // Reset Password Button
                AppButton(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
                  text: LocaleKeys.verify.tr(),
                  isLoading: _isLoading,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  isFullWidth: true,
                  onPressed: _verifyCodeAndResetPassword,
                ),
                const SizedBox(height: AppDimensions.spacingXL),

                // Didn't receive code text
                GestureDetector(
                  onTap: _resendCode,
                  child: Text(
                    LocaleKeys.resend.tr(),
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: theme.theme.colorScheme.primary,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCodeDigitBox(int index, ThemeData theme) {
    return SizedBox(
      width: 54.r,
      height: 54.r,
      child: TextField(
        controller: _codeControllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.symmetric(vertical: 10.r),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
            borderSide: BorderSide(
              color: theme.inputDecorationTheme.enabledBorder?.borderSide.color ?? theme.dividerColor,
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
            borderSide: BorderSide(
              color: theme.primaryColor,
              width: 2,
            ),
          ),
        ),
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.onSurface,
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 5) {
            _focusNodes[index + 1].requestFocus();
          }
        },
      ),
    );
  }

  Widget _buildDescriptionText(ThemeData theme) {
    // Get the localized text without the email
    String fullText = LocaleKeys.verifyCodeDescription.tr(namedArgs: {
      'email': _email,
    });

    // Find the email position in the text
    int emailIndex = fullText.indexOf(_email);

    if (emailIndex == -1) {
      // Fallback if email is not found
      return Text(
        fullText,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          color: theme.textTheme.bodySmall?.color,
        ),
      );
    }

    // Split the text into parts
    String beforeEmail = fullText.substring(0, emailIndex);
    String afterEmail = fullText.substring(emailIndex + _email.length);

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: TextStyle(
          fontSize: 16,
          color: theme.colorScheme.onSurface.withOpacity(0.7),
        ),
        children: [
          if (beforeEmail.isNotEmpty) TextSpan(text: beforeEmail),
          TextSpan(
            text: _email,
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (afterEmail.isNotEmpty) TextSpan(text: afterEmail),
        ],
      ),
    );
  }
}
